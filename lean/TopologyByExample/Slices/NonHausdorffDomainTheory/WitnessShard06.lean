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
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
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
private noncomputable abbrev sp56 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp61 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp63 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp66 := TopologyByExample.LineWithOrigins Bool
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.Telophase := by
  have h2 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h4 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h4
private theorem fact2 : ¬(T1Space (sp56)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic68 _ _ _ Shared02.fact190 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic71 _ _ _ Shared02.fact184 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(T2Space (sp56)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic68 _ _ _ Shared02.fact191 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(CompactSpace (sp56)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic68 _ _ _ Shared02.fact177 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h20 : Nonempty TopologyByExample.Telophase := condition0
  have _h21 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic68 _ _ _ Shared02.fact193 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(BaireSpace (sp56)) :=
  have _h24 : Nonempty TopologyByExample.Telophase := condition0
  have _h25 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic69 _ _ _ _ _ _ _ Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : TopologyByExample.TDSpace (sp11) :=
  propLogic47 _ _ _ Shared00.fact212 Shared01.fact308 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(T1Space (sp11)) :=
  propLogic46 _ _ _ Shared01.fact285 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact227 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(T2Space (sp11)) :=
  propLogic48 _ _ _ Shared00.fact231 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : TopologyByExample.DSpace (sp11) :=
  propLogic47 _ _ _ Shared00.fact224 Shared01.fact276 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic4 _ _ Shared00.fact229 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact14 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic47 _ _ _ fact13 Shared01.fact312 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic46 _ _ _ Shared01.fact307 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic48 _ _ _ Shared00.fact208 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact228 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact207 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic46 _ _ _ Shared01.fact273 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(CompactSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic46 _ _ _ Shared01.fact288 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(PrespectralSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact206 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact214 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact225 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic48 _ _ _ Shared00.fact232 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(Finite (sp11)) :=
  propLogic48 _ _ _ Shared00.fact226 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(Countable (sp11)) :=
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(FirstCountableTopology (sp11)) :=
  propLogic46 _ _ _ Shared01.fact282 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : ¬(SecondCountableTopology (sp11)) :=
  propLogic46 _ _ _ Shared01.fact305 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : ¬(BaireSpace (sp11)) :=
  propLogic46 _ _ _ Shared01.fact257 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact32 : T0Space (sp11) :=
  propLogic47 _ _ _ Shared00.fact230 Shared01.fact310 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty (sp56) := by
  have h79 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h79
  have h80 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h80
  have h78 : Nonempty (sp56) := inferInstance
  exact h78
private theorem fact34 : ¬(T1Space (sp33)) :=
  have _h81 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h84 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact36 : ¬(T2Space (sp33)) :=
  have _h87 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact37 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h90 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact38 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ fact7 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact39 : TopologyByExample.TDSpace (sp50) :=
  propLogic15 _ _ _ Shared00.fact212 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact40 : TopologyByExample.TDSpace (sp23) :=
  propLogic76 _ _ _ Shared02.fact214 fact39 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty (sp66) := by
  have h101 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h101
  have h102 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h101
    exact (inferInstance))
  let : Nonempty Bool := h102
  have h100 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h101
    let h_nonempty := h102
    exact (inferInstance))
  exact h100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.NatUpperSpace := by
  have h104 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h104
private theorem fact43 : ¬(T1Space (sp50)) :=
  have _h103 : Nonempty (sp66) := condition41
  have _h105 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic46 _ _ _ Shared03.fact703 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact44 : ¬(T1Space (sp23)) :=
  propLogic68 _ _ _ fact43 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact45 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h110 : Nonempty (sp66) := condition41
  have _h111 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic57 _ _ _ Shared00.fact227 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact46 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic68 _ _ _ fact45 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact47 : ¬(T2Space (sp50)) :=
  have _h116 : Nonempty (sp66) := condition41
  have _h117 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact231 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact48 : ¬(T2Space (sp23)) :=
  propLogic68 _ _ _ fact47 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.DSpace (sp50)) :=
  have _h122 : Nonempty (sp66) := condition41
  have _h123 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic46 _ _ _ Shared03.fact682 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact50 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic68 _ _ _ fact49 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact51 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h128 : Nonempty (sp66) := condition41
  have _h129 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic59 _ _ _ _ _ Shared03.fact696 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact52 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic68 _ _ _ fact51 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact53 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h134 : Nonempty (sp66) := condition41
  have _h135 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic46 _ _ _ Shared03.fact697 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic68 _ _ _ fact53 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic67 _ _ _ Shared02.fact195 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact236 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact207 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact215 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic15 _ _ _ Shared00.fact221 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared02.fact220 fact59 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact61 : ¬(CompactSpace (sp50)) :=
  have _h152 : Nonempty (sp66) := condition41
  have _h153 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact62 : ¬(CompactSpace (sp23)) :=
  propLogic68 _ _ _ fact61 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact63 : LocallyCompactSpace (sp50) :=
  propLogic15 _ _ _ Shared00.fact220 Shared03.fact674 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact64 : LocallyCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared02.fact219 fact63 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact65 : ¬(PrespectralSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact206 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact66 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h164 : Nonempty (sp66) := condition41
  have _h165 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic56 _ _ _ _ _ Shared00.fact214 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic68 _ _ _ fact66 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact235 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact205 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact70 : ¬(Finite (sp23)) :=
  propLogic67 _ _ _ Shared02.fact229 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact71 : ¬(Countable (sp23)) :=
  propLogic67 _ _ _ Shared02.fact224 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact72 : ¬(FirstCountableTopology (sp23)) :=
  propLogic67 _ _ _ Shared02.fact233 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact73 : ¬(SecondCountableTopology (sp23)) :=
  propLogic67 _ _ _ Shared02.fact238 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact74 : ¬(BaireSpace (sp50)) :=
  have _h182 : Nonempty (sp66) := condition41
  have _h183 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic55 _ _ _ _ _ _ _ Shared03.fact659 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : ¬(BaireSpace (sp23)) :=
  propLogic68 _ _ _ fact74 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact76 : T0Space (sp50) :=
  propLogic15 _ _ _ Shared00.fact230 Shared03.fact695 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact77 : T0Space (sp23) :=
  propLogic76 _ _ _ Shared02.fact241 fact76 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact78 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic95 _ _ _ Shared02.fact589 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact79 : ¬(T1Space (sp19)) :=
  propLogic95 _ _ _ Shared02.fact676 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h197 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h197
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h196 : Nonempty (sp66) := condition41
  have _h198 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic71 _ _ _ Shared02.fact446 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic94 _ _ _ fact81 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact83 : ¬(T2Space (sp43)) :=
  have _h203 : Nonempty (sp66) := condition41
  have _h204 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact462 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(T2Space (sp19)) :=
  propLogic94 _ _ _ fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact85 : TopologyByExample.DSpace (sp43) :=
  propLogic16 _ _ _ Shared00.fact224 Shared02.fact439 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : TopologyByExample.DSpace (sp19) :=
  propLogic93 _ _ _ Shared02.fact660 fact85 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h213 : Nonempty (sp66) := condition41
  have _h214 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic73 _ _ _ _ _ Shared02.fact445 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic94 _ _ _ fact87 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h219 : Nonempty (sp66) := condition41
  have _h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact449 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic94 _ _ _ fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h225 : Nonempty (sp66) := condition41
  have _h226 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact468 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic94 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact93 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h231 : Nonempty (sp66) := condition41
  have _h232 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic73 _ _ _ _ _ Shared02.fact733 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic94 _ _ _ fact93 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h237 : Nonempty (sp66) := condition41
  have _h238 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact472 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic94 _ _ _ fact95 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact97 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h243 : Nonempty (sp66) := condition41
  have _h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact471 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic94 _ _ _ fact97 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact99 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic16 _ _ _ Shared00.fact221 Shared02.fact434 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic93 _ _ _ Shared02.fact574 fact99 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact101 : ¬(CompactSpace (sp43)) :=
  have _h253 : Nonempty (sp66) := condition41
  have _h254 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic67 _ _ _ Shared00.fact217 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(CompactSpace (sp19)) :=
  propLogic94 _ _ _ fact101 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact103 : LocallyCompactSpace (sp43) :=
  propLogic16 _ _ _ Shared00.fact220 Shared02.fact433 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : LocallyCompactSpace (sp19) :=
  propLogic93 _ _ _ Shared02.fact564 fact103 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact105 : ¬(PrespectralSpace (sp43)) :=
  have _h263 : Nonempty (sp66) := condition41
  have _h264 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic67 _ _ _ Shared00.fact206 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(PrespectralSpace (sp19)) :=
  propLogic94 _ _ _ fact105 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h269 : Nonempty (sp66) := condition41
  have _h270 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic70 _ _ _ _ _ Shared00.fact214 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic94 _ _ _ fact107 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact109 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h275 : Nonempty (sp66) := condition41
  have _h276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic67 _ _ _ Shared00.fact225 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic94 _ _ _ fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h281 : Nonempty (sp66) := condition41
  have _h282 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared02.fact466 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic94 _ _ _ fact111 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact113 : ¬(Finite (sp43)) :=
  have _h287 : Nonempty (sp66) := condition41
  have _h288 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic68 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(Finite (sp19)) :=
  propLogic94 _ _ _ fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact115 : ¬(Countable (sp43)) :=
  have _h293 : Nonempty (sp66) := condition41
  have _h294 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic67 _ _ _ Shared00.fact223 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(Countable (sp19)) :=
  propLogic94 _ _ _ fact115 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact117 : ¬(FirstCountableTopology (sp43)) :=
  have _h299 : Nonempty (sp66) := condition41
  propLogic40 _ _ Shared02.fact443 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(FirstCountableTopology (sp19)) :=
  propLogic94 _ _ _ fact117 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact119 : ¬(SecondCountableTopology (sp43)) :=
  have _h304 : Nonempty (sp66) := condition41
  propLogic40 _ _ Shared02.fact492 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(SecondCountableTopology (sp19)) :=
  propLogic94 _ _ _ fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact121 : ¬(BaireSpace (sp43)) :=
  have _h309 : Nonempty (sp66) := condition41
  have _h310 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition80
  propLogic69 _ _ _ _ _ _ _ Shared02.fact424 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(BaireSpace (sp19)) :=
  propLogic94 _ _ _ fact121 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact123 : T0Space (sp43) :=
  propLogic16 _ _ _ Shared00.fact230 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T0Space (sp19) :=
  propLogic93 _ _ _ Shared02.fact591 fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact125 : TopologyByExample.TDSpace (sp43) :=
  propLogic16 _ _ _ Shared00.fact212 Shared02.fact451 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : T1Space (sp43) :=
  propLogic16 _ _ _ Shared00.fact211 Shared02.fact438 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact128 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact129 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact130 : TopologyByExample.TDSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact27 fact129 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : T1Space (sp61) :=
  propLogic47 _ _ _ Shared00.fact23 fact128 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact133 : TopologyByExample.KCSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact13 fact132 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact134 : T2Space (sp61) :=
  propLogic47 _ _ _ Shared00.fact12 fact127 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact135 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact136 : TopologyByExample.DSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact24 fact135 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact137 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact138 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact29 fact137 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact139 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.SoberSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact21 fact139 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic48 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(CompactSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact147 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact148 : ¬(PrespectralSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact149 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic47 _ _ _ Shared00.fact14 fact149 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact152 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact153 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic46 _ _ _ fact155 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact157 : ¬(Finite (sp61)) :=
  propLogic48 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact158 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact159 : Countable (sp61) :=
  propLogic47 _ _ _ Shared00.fact3 fact158 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : ¬(FirstCountableTopology (sp61)) :=
  propLogic48 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : ¬(SecondCountableTopology (sp61)) :=
  propLogic48 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact163 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic62 _ _ _ _ fact158 fact128 fact162 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty TopologyByExample.KirchSpace := by
  have h389 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h389
private theorem fact165 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h390 : Nonempty TopologyByExample.KirchSpace := condition164
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact166 : ¬(BaireSpace (sp61)) :=
  propLogic46 _ _ _ fact165 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact167 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact168 : T0Space (sp61) :=
  propLogic47 _ _ _ Shared00.fact10 fact167 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h398 : Nonempty (sp66) := condition41
  have _h399 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact208 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact170 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h402 : Nonempty (sp66) := condition41
  have _h403 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic58 _ _ _ _ _ Shared00.fact228 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact171 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h406 : Nonempty (sp66) := condition41
  have _h407 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact207 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact172 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h410 : Nonempty (sp66) := condition41
  have _h411 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact173 : ¬(PrespectralSpace (sp50)) :=
  have _h414 : Nonempty (sp66) := condition41
  have _h415 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact206 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h418 : Nonempty (sp66) := condition41
  have _h419 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact225 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h422 : Nonempty (sp66) := condition41
  have _h423 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact232 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact176 : ¬(Finite (sp50)) :=
  have _h426 : Nonempty (sp66) := condition41
  have _h427 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact226 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact177 : ¬(Countable (sp50)) :=
  have _h430 : Nonempty (sp66) := condition41
  have _h431 : Nonempty TopologyByExample.NatUpperSpace := condition42
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact178 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact179 : FirstCountableTopology (sp50) :=
  propLogic15 _ _ _ fact178 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact180 : SecondCountableTopology (sp66) :=
  have h438 : Finite Bool := inferInstance
  let : Finite Bool := h438
  have h439 : Countable Bool := (by
    let I := Bool
    let h_finite := h438
    exact (inferInstance))
  let : Countable Bool := h439
  (by
    let I := Bool
    let h_finite := h438
    let h_countable := h439
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact181 : SecondCountableTopology (sp50) :=
  propLogic15 _ _ _ fact180 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact182 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact183 : ¬(T1Space (sp32)) :=
  propLogic94 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact227 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact185 : ¬(T2Space (sp32)) :=
  propLogic95 _ _ _ Shared00.fact231 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : TopologyByExample.DSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact224 Shared01.fact400 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic95 _ _ _ Shared00.fact208 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact228 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact207 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact213 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact221 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(CompactSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact217 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : LocallyCompactSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact220 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(PrespectralSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact206 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact214 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact225 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact232 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(Finite (sp32)) :=
  propLogic95 _ _ _ Shared00.fact226 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(Countable (sp32)) :=
  propLogic95 _ _ _ Shared00.fact223 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : FirstCountableTopology (sp32) :=
  propLogic93 _ _ _ fact178 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : SecondCountableTopology (sp32) :=
  propLogic93 _ _ _ fact180 Shared01.fact408 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact204 : ¬(BaireSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : T0Space (sp32) :=
  propLogic93 _ _ _ Shared00.fact230 Shared01.fact413 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic95 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact207 : ¬(T1Space (sp6)) :=
  propLogic95 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact208 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic95 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact209 : ¬(T2Space (sp6)) :=
  propLogic95 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact210 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic94 _ _ _ fact210 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic94 _ _ _ fact212 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact540 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic94 _ _ _ fact214 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact216 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic95 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact218 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic94 _ _ _ fact217 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact219 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact498 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact220 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic94 _ _ _ fact219 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact221 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact501 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic94 _ _ _ fact221 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic93 _ _ _ Shared03.fact43 Shared00.fact516 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact224 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic93 _ _ _ Shared03.fact360 fact223 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact225 : ¬(CompactSpace (sp26)) :=
  propLogic95 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact226 : ¬(CompactSpace (sp6)) :=
  propLogic94 _ _ _ fact225 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact227 : LocallyCompactSpace (sp26) :=
  propLogic93 _ _ _ Shared03.fact42 Shared00.fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : LocallyCompactSpace (sp6) :=
  propLogic93 _ _ _ Shared03.fact346 fact227 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact229 : PrespectralSpace (sp26) :=
  propLogic93 _ _ _ Shared03.fact40 Shared00.fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : PrespectralSpace (sp6) :=
  propLogic93 _ _ _ Shared03.fact357 fact229 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic94 _ _ _ fact231 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact233 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic94 _ _ _ fact233 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic95 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact236 : ¬(Finite (sp6)) :=
  propLogic95 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact237 : ¬(Countable (sp26)) :=
  propLogic94 _ _ _ Shared00.fact518 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(Countable (sp6)) :=
  propLogic94 _ _ _ fact237 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact239 : FirstCountableTopology (sp26) :=
  propLogic93 _ _ _ Shared03.fact47 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : FirstCountableTopology (sp6) :=
  propLogic93 _ _ _ Shared03.fact365 fact239 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact241 : SecondCountableTopology (sp26) :=
  propLogic93 _ _ _ Shared03.fact57 Shared00.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : SecondCountableTopology (sp6) :=
  propLogic93 _ _ _ Shared03.fact364 fact241 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact243 : ¬(BaireSpace (sp26)) :=
  propLogic94 _ _ _ Shared00.fact500 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(BaireSpace (sp6)) :=
  propLogic94 _ _ _ fact243 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact245 : T0Space (sp26) :=
  propLogic93 _ _ _ Shared03.fact60 Shared00.fact545 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : T0Space (sp6) :=
  propLogic93 _ _ _ Shared03.fact372 fact245 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact247 : TopologyByExample.TDSpace (sp26) :=
  propLogic93 _ _ _ Shared03.fact61 Shared00.fact543 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(T1Space (sp26)) :=
  propLogic95 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic95 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(T2Space (sp26)) :=
  propLogic95 _ _ _ Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic94 _ _ _ Shared00.fact495 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(Finite (sp26)) :=
  propLogic95 _ _ _ Shared03.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact255 : ¬(T1Space (sp9)) :=
  propLogic48 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact257 : ¬(T2Space (sp9)) :=
  propLogic48 _ _ _ Shared01.fact416 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact258 : TopologyByExample.DSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact45 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact259 : TopologyByExample.DSpace (sp9) :=
  propLogic47 _ _ _ Shared01.fact400 fact258 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact260 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact261 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact262 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic48 _ _ _ Shared01.fact381 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact407 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact382 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact384 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact266 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact43 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact267 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic47 _ _ _ Shared01.fact396 fact266 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nonempty TopologyByExample.KhalimskyLine := by
  have h615 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h617 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h617
private theorem fact270 : ¬(CompactSpace (sp49)) :=
  have _h616 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h618 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic67 _ _ _ Shared03.fact39 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact271 : ¬(CompactSpace (sp9)) :=
  propLogic46 _ _ _ fact270 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact272 : LocallyCompactSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact42 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact273 : LocallyCompactSpace (sp9) :=
  propLogic47 _ _ _ Shared01.fact406 fact272 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact274 : PrespectralSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact40 Shared03.fact339 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact275 : PrespectralSpace (sp9) :=
  propLogic47 _ _ _ Shared01.fact392 fact274 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact276 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h631 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h632 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic66 _ _ _ _ _ Shared03.fact236 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic46 _ _ _ fact276 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h637 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h638 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic46 _ _ _ fact278 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact418 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact281 : ¬(Finite (sp9)) :=
  propLogic48 _ _ _ Shared01.fact401 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact282 : ¬(Countable (sp49)) :=
  have _h647 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h648 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact283 : ¬(Countable (sp9)) :=
  propLogic46 _ _ _ fact282 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact284 : FirstCountableTopology (sp49) :=
  propLogic16 _ _ _ Shared03.fact47 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact285 : FirstCountableTopology (sp9) :=
  propLogic47 _ _ _ Shared01.fact404 fact284 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact286 : SecondCountableTopology (sp49) :=
  propLogic16 _ _ _ Shared03.fact57 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact287 : SecondCountableTopology (sp9) :=
  propLogic47 _ _ _ Shared01.fact408 fact286 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact288 : ¬(BaireSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact289 : T0Space (sp49) :=
  propLogic16 _ _ _ Shared03.fact60 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact290 : T0Space (sp9) :=
  propLogic47 _ _ _ Shared01.fact413 fact289 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact291 : TopologyByExample.TDSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact61 Shared03.fact271 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : ¬(T1Space (sp36)) :=
  propLogic95 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact293 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : ¬(T2Space (sp36)) :=
  propLogic95 _ _ _ Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : TopologyByExample.DSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact45 Shared03.fact244 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact279 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact225 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact234 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact43 Shared03.fact483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : ¬(CompactSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : LocallyCompactSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact42 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : PrespectralSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact40 Shared03.fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact237 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact307 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact309 : ¬(Finite (sp36)) :=
  propLogic95 _ _ _ Shared03.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact310 : ¬(Countable (sp36)) :=
  propLogic94 _ _ _ Shared03.fact240 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact311 : FirstCountableTopology (sp36) :=
  propLogic93 _ _ _ Shared03.fact47 Shared03.fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact312 : SecondCountableTopology (sp36) :=
  propLogic93 _ _ _ Shared03.fact57 Shared03.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact313 : ¬(BaireSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact232 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : T0Space (sp36) :=
  propLogic93 _ _ _ Shared03.fact60 Shared03.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact315 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact316 : T1Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact317 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact318 : TopologyByExample.TDSpace (sp59) :=
  propLogic47 _ _ _ fact317 Shared03.fact699 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact319 : ¬(T1Space (sp59)) :=
  propLogic46 _ _ _ Shared03.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic46 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : ¬(T2Space (sp59)) :=
  propLogic46 _ _ _ Shared03.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic46 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic46 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact324 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic46 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact325 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact326 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact327 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic48 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact317 fact327 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact330 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic48 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact331 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact332 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic14 _ _ _ fact315 fact331 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact333 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact334 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact335 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact336 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic48 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic48 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact338 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact338 fact333 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact340 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic48 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact341 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact342 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact343 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact344 : ¬(CompactSpace (sp59)) :=
  propLogic48 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact345 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic48 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact347 : ¬(PrespectralSpace (sp59)) :=
  propLogic48 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact349 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact348 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact350 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic47 _ _ _ fact349 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic48 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact354 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic48 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h790 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h789 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic49 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact356 fact325 h790
  exact h789
private theorem fact358 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic13 _ _ _ fact316 fact357 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact359 : ¬(Finite (sp59)) :=
  propLogic48 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact361 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic26 _ _ _ fact316 fact360 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact362 : ¬(Countable (sp59)) :=
  propLogic48 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact364 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact365 : FirstCountableTopology (sp59) :=
  propLogic47 _ _ _ fact364 Shared03.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : SecondCountableTopology (sp59) :=
  propLogic47 _ _ _ fact363 Shared03.fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : ¬(BaireSpace (sp59)) :=
  propLogic46 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : T0Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact369 : T0Space (sp59) :=
  propLogic47 _ _ _ fact368 Shared03.fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic94 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(T1Space (sp41)) :=
  propLogic94 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic94 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(T2Space (sp41)) :=
  propLogic94 _ _ _ Shared01.fact416 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact375 : TopologyByExample.DSpace (sp41) :=
  propLogic93 _ _ _ fact374 Shared01.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic94 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic94 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic95 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic95 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact380 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic95 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic95 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact382 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic95 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(CompactSpace (sp41)) :=
  propLogic95 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic95 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(PrespectralSpace (sp41)) :=
  propLogic95 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic93 _ _ _ fact349 Shared01.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic95 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic95 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(Finite (sp41)) :=
  propLogic95 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : ¬(Countable (sp41)) :=
  propLogic95 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : FirstCountableTopology (sp41) :=
  propLogic93 _ _ _ fact364 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : SecondCountableTopology (sp41) :=
  propLogic93 _ _ _ fact363 Shared01.fact408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(BaireSpace (sp41)) :=
  propLogic94 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : T0Space (sp41) :=
  propLogic93 _ _ _ fact368 Shared01.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : TopologyByExample.TDSpace (sp46) :=
  propLogic47 _ _ _ fact317 Shared01.fact232 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact396 : ¬(T1Space (sp46)) :=
  propLogic46 _ _ _ Shared01.fact234 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact397 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic46 _ _ _ Shared01.fact227 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact398 : ¬(T2Space (sp46)) :=
  propLogic46 _ _ _ Shared01.fact235 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact399 : TopologyByExample.DSpace (sp46) :=
  propLogic47 _ _ _ fact374 Shared01.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact400 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic46 _ _ _ Shared01.fact236 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact401 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic46 _ _ _ Shared01.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact402 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic48 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact403 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic48 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic48 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact405 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic48 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact406 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic48 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact407 : ¬(CompactSpace (sp46)) :=
  propLogic48 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact408 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic48 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact409 : ¬(PrespectralSpace (sp46)) :=
  propLogic48 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact410 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic47 _ _ _ fact349 Shared01.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact411 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic48 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic48 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact413 : ¬(Finite (sp46)) :=
  propLogic48 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact414 : ¬(Countable (sp46)) :=
  propLogic48 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact415 : FirstCountableTopology (sp46) :=
  propLogic47 _ _ _ fact364 Shared01.fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact416 : SecondCountableTopology (sp46) :=
  propLogic47 _ _ _ fact363 Shared01.fact230 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact417 : ¬(BaireSpace (sp46)) :=
  propLogic46 _ _ _ Shared01.fact218 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact418 : T0Space (sp46) :=
  propLogic47 _ _ _ fact368 Shared01.fact233 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact419 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ fact317 Shared03.fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact420 : T1Space (sp64) :=
  propLogic76 _ _ _ fact316 Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact421 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact422 : ¬(T2Space (sp64)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact423 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ fact374 Shared03.fact242 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact424 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact425 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact427 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact429 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic67 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact431 : ¬(CompactSpace (sp64)) :=
  propLogic67 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic67 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact433 : ¬(PrespectralSpace (sp64)) :=
  propLogic67 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ fact349 Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic67 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact437 : ¬(Finite (sp64)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact438 : ¬(Countable (sp64)) :=
  propLogic67 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact439 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ fact364 Shared03.fact250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact440 : SecondCountableTopology (sp64) :=
  propLogic76 _ _ _ fact363 Shared03.fact249 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact441 : ¬(BaireSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact442 : T0Space (sp64) :=
  propLogic76 _ _ _ fact368 Shared03.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact443 : TopologyByExample.TDSpace (sp38) :=
  propLogic44 _ _ fact318 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition444 : Nonempty (sp59) := by
  have h959 : Nonempty TopologyByExample.NatUpperSpace := condition42
  let : Nonempty TopologyByExample.NatUpperSpace := h959
  have h958 : Nonempty (sp59) := inferInstance
  exact h958
private theorem fact445 : ¬(T1Space (sp38)) :=
  have _h960 : Nonempty (sp59) := condition444
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h963 : Nonempty (sp59) := condition444
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact447 : ¬(T2Space (sp38)) :=
  have _h966 : Nonempty (sp59) := condition444
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact448 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic43 _ _ fact322 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact449 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic43 _ _ fact323 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact450 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic43 _ _ fact324 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic43 _ _ fact328 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic43 _ _ fact330 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ fact336 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ fact337 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact455 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic43 _ _ fact340 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact456 : CompactSpace (sp38) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact457 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic43 _ _ fact345 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact458 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ fact347 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact459 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic44 _ _ fact350 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h995 : Nonempty (sp59) := condition444
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact462 : ¬(Finite (sp38)) :=
  propLogic43 _ _ fact359 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact463 : ¬(Countable (sp38)) :=
  propLogic43 _ _ fact362 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact464 : FirstCountableTopology (sp38) :=
  propLogic44 _ _ fact365 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact465 : SecondCountableTopology (sp38) :=
  propLogic44 _ _ fact366 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact466 : ¬(BaireSpace (sp38)) :=
  propLogic43 _ _ fact367 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact467 : T0Space (sp38) :=
  propLogic44 _ _ fact369 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic43 _ _ fact370 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty (CofiniteTopology ℕ) := by
  have h1015 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1015
  have h1014 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1015
    exact (inferInstance))
  exact h1014
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1017 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1017
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition471 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1016 : Nonempty (CofiniteTopology ℕ) := condition469
  let : Nonempty (CofiniteTopology ℕ) := h1016
  have h1018 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h1018
  have h1013 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1013
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty (sp41) := by
  have h1019 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition471
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1019
  have h1012 : Nonempty (sp41) := inferInstance
  exact h1012
private theorem fact473 : ¬(T1Space (sp20)) :=
  have _h1020 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact474 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1023 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact475 : ¬(T2Space (sp20)) :=
  have _h1026 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact476 : TopologyByExample.DSpace (sp20) :=
  propLogic44 _ _ fact375 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact477 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic43 _ _ fact376 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact478 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic43 _ _ fact377 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact479 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic43 _ _ fact378 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact480 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic43 _ _ fact379 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact481 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic43 _ _ fact380 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact482 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic43 _ _ fact381 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact483 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic43 _ _ fact382 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact484 : CompactSpace (sp20) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact485 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic43 _ _ fact384 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact486 : ¬(PrespectralSpace (sp20)) :=
  propLogic43 _ _ fact385 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact487 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic44 _ _ fact386 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact488 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ fact387 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact489 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1055 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact490 : ¬(Finite (sp20)) :=
  propLogic43 _ _ fact389 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact491 : ¬(Countable (sp20)) :=
  propLogic43 _ _ fact390 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact492 : FirstCountableTopology (sp20) :=
  propLogic44 _ _ fact391 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact493 : SecondCountableTopology (sp20) :=
  propLogic44 _ _ fact392 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact494 : ¬(BaireSpace (sp20)) :=
  propLogic43 _ _ fact393 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact495 : T0Space (sp20) :=
  propLogic44 _ _ fact394 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact496 : TopologyByExample.TDSpace (sp47) :=
  propLogic44 _ _ fact419 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition497 : Nonempty (sp64) := by
  have h1073 : Nonempty (CofiniteTopology ℕ) := condition469
  let : Nonempty (CofiniteTopology ℕ) := h1073
  have h1072 : Nonempty (sp64) := inferInstance
  exact h1072
private theorem fact498 : ¬(T1Space (sp47)) :=
  have _h1074 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact499 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1077 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact500 : ¬(T2Space (sp47)) :=
  have _h1080 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact501 : TopologyByExample.DSpace (sp47) :=
  propLogic44 _ _ fact423 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact502 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic43 _ _ fact424 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic43 _ _ fact425 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact504 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic43 _ _ fact426 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact505 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic43 _ _ fact427 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact506 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic43 _ _ fact428 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact507 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic43 _ _ fact429 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact508 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic43 _ _ fact430 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact509 : CompactSpace (sp47) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact510 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic43 _ _ fact432 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact511 : ¬(PrespectralSpace (sp47)) :=
  propLogic43 _ _ fact433 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact512 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic44 _ _ fact434 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact513 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic43 _ _ fact435 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact514 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1109 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact515 : ¬(Finite (sp47)) :=
  propLogic43 _ _ fact437 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact516 : ¬(Countable (sp47)) :=
  propLogic43 _ _ fact438 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact517 : FirstCountableTopology (sp47) :=
  propLogic44 _ _ fact439 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact518 : SecondCountableTopology (sp47) :=
  propLogic44 _ _ fact440 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact519 : ¬(BaireSpace (sp47)) :=
  propLogic43 _ _ fact441 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact520 : T0Space (sp47) :=
  propLogic44 _ _ fact442 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact521 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact522 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1126 : Nonempty TopologyByExample.KirchSpace := condition164
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact523 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic49 _ _ _ fact521 fact522 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact524 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact128 fact523 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact129 fact524 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact526 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact127 fact153 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact527 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact526 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact529 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact530 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact139 fact527 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact531 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact532 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ _ fact531 fact127 fact153 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact533 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact534 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact533 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact536 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic119 _ _ _ fact162 fact522 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact537 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic13 _ _ _ fact167 fact536 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact538 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic20 _ _ _ fact158 fact531 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact539 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact540 : ¬(T1Space (sp14)) :=
  propLogic95 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact542 : ¬(T2Space (sp14)) :=
  propLogic95 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact543 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic94 _ _ _ fact543 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact546 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic94 _ _ _ fact545 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic94 _ _ _ fact547 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic95 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact551 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic94 _ _ _ fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact617 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic94 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact623 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact555 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic94 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic93 _ _ _ Shared03.fact43 Shared02.fact633 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact360 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact558 : ¬(CompactSpace (sp40)) :=
  propLogic95 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact559 : ¬(CompactSpace (sp14)) :=
  propLogic94 _ _ _ fact558 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact560 : LocallyCompactSpace (sp40) :=
  propLogic93 _ _ _ Shared03.fact42 Shared02.fact639 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact561 : LocallyCompactSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact346 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact562 : PrespectralSpace (sp40) :=
  propLogic93 _ _ _ Shared03.fact40 Shared02.fact630 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact563 : PrespectralSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact357 fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact564 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic93 _ _ _ Shared03.fact36 Shared02.fact626 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact565 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact787 fact564 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic94 _ _ _ fact566 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact569 : ¬(Finite (sp14)) :=
  propLogic95 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact570 : Countable (sp40) :=
  propLogic93 _ _ _ Shared03.fact44 Shared02.fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact571 : Countable (sp14) :=
  propLogic93 _ _ _ Shared03.fact363 fact570 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact572 : FirstCountableTopology (sp40) :=
  propLogic93 _ _ _ Shared03.fact47 Shared02.fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact573 : FirstCountableTopology (sp14) :=
  propLogic93 _ _ _ Shared03.fact365 fact572 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact574 : SecondCountableTopology (sp40) :=
  propLogic93 _ _ _ Shared03.fact57 Shared02.fact643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact575 : SecondCountableTopology (sp14) :=
  propLogic93 _ _ _ Shared03.fact364 fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact576 : ¬(BaireSpace (sp40)) :=
  propLogic94 _ _ _ Shared02.fact622 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact577 : ¬(BaireSpace (sp14)) :=
  propLogic94 _ _ _ fact576 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact578 : T0Space (sp40) :=
  propLogic93 _ _ _ Shared03.fact60 Shared02.fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact579 : T0Space (sp14) :=
  propLogic93 _ _ _ Shared03.fact372 fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact580 : TopologyByExample.TDSpace (sp40) :=
  propLogic93 _ _ _ Shared03.fact61 Shared02.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact581 : ¬(T1Space (sp40)) :=
  propLogic95 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic95 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact583 : ¬(T2Space (sp40)) :=
  propLogic95 _ _ _ Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic94 _ _ _ Shared02.fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(Finite (sp40)) :=
  propLogic95 _ _ _ Shared03.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(T1Space (sp39)) :=
  propLogic95 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic95 _ _ _ Shared03.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(T2Space (sp39)) :=
  propLogic95 _ _ _ Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : TopologyByExample.DSpace (sp39) :=
  propLogic93 _ _ _ Shared03.fact45 Shared01.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic94 _ _ _ Shared01.fact381 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact407 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact382 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact384 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic93 _ _ _ Shared03.fact43 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(CompactSpace (sp39)) :=
  propLogic95 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : LocallyCompactSpace (sp39) :=
  propLogic93 _ _ _ Shared03.fact42 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : PrespectralSpace (sp39) :=
  propLogic93 _ _ _ Shared03.fact40 Shared01.fact392 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic93 _ _ _ Shared03.fact36 Shared01.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(Finite (sp39)) :=
  propLogic95 _ _ _ Shared03.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : Countable (sp39) :=
  propLogic93 _ _ _ Shared03.fact44 Shared01.fact398 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : FirstCountableTopology (sp39) :=
  propLogic93 _ _ _ Shared03.fact47 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : SecondCountableTopology (sp39) :=
  propLogic93 _ _ _ Shared03.fact57 Shared01.fact408 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(BaireSpace (sp39)) :=
  propLogic94 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : T0Space (sp39) :=
  propLogic93 _ _ _ Shared03.fact60 Shared01.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : TopologyByExample.TDSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact61 Shared03.fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(T1Space (sp63)) :=
  propLogic67 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : ¬(T2Space (sp63)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : TopologyByExample.DSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact45 Shared03.fact242 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact43 Shared03.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(CompactSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : LocallyCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact42 Shared03.fact481 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : PrespectralSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact40 Shared03.fact479 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact36 Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic67 _ _ _ Shared03.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : ¬(Finite (sp63)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : Countable (sp63) :=
  propLogic76 _ _ _ Shared03.fact44 Shared03.fact227 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact47 Shared03.fact250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : SecondCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact57 Shared03.fact249 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : ¬(BaireSpace (sp63)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : T0Space (sp63) :=
  propLogic76 _ _ _ Shared03.fact60 Shared03.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic95 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact636 : ¬(T1Space (sp28)) :=
  propLogic95 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact637 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic95 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact638 : ¬(T2Space (sp28)) :=
  propLogic95 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact639 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact762 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact640 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact775 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact641 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact771 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic95 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact643 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic93 _ _ _ Shared00.fact253 Shared03.fact769 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact644 : TopologyByExample.BSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact31 Shared03.fact905 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : TopologyByExample.BSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact344 fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact646 : TopologyByExample.CSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact35 Shared03.fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : TopologyByExample.CSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact345 fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact648 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact360 Shared03.fact761 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact649 : ¬(CompactSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact759 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact650 : LocallyCompactSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact346 Shared03.fact766 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact651 : PrespectralSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact357 Shared03.fact760 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact36 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic93 _ _ _ Shared03.fact787 fact652 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact655 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic95 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact656 : ¬(Finite (sp28)) :=
  propLogic95 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact657 : Countable (sp57) :=
  propLogic47 _ _ _ Shared03.fact44 Shared03.fact680 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : Countable (sp28) :=
  propLogic93 _ _ _ Shared03.fact363 fact657 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact659 : FirstCountableTopology (sp28) :=
  propLogic93 _ _ _ Shared03.fact365 Shared03.fact764 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact660 : SecondCountableTopology (sp28) :=
  propLogic93 _ _ _ Shared03.fact364 Shared03.fact770 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact661 : ¬(BaireSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact758 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact662 : T0Space (sp28) :=
  propLogic93 _ _ _ Shared03.fact372 Shared03.fact772 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact663 : TopologyByExample.TDSpace (sp57) :=
  propLogic47 _ _ _ Shared03.fact61 Shared03.fact699 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : AlexandrovDiscrete (sp57) :=
  propLogic47 _ _ _ Shared03.fact30 Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic43 _ _ fact587 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition666 : Nonempty (sp39) := by
  have h1412 : Nonempty TopologyByExample.KhalimskyLine := condition268
  let : Nonempty TopologyByExample.KhalimskyLine := h1412
  have h1411 : Nonempty (sp39) := inferInstance
  exact h1411
private theorem fact667 : ¬(T1Space (sp16)) :=
  have _h1413 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1416 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact669 : ¬(T2Space (sp16)) :=
  have _h1419 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact670 : TopologyByExample.DSpace (sp16) :=
  propLogic44 _ _ fact591 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact671 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ fact592 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact672 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ fact593 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact673 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic43 _ _ fact594 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact674 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic43 _ _ fact595 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact675 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic43 _ _ fact596 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact676 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic43 _ _ fact597 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact677 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic44 _ _ fact598 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact678 : CompactSpace (sp16) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact679 : LocallyCompactSpace (sp16) :=
  propLogic44 _ _ fact600 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact680 : PrespectralSpace (sp16) :=
  propLogic44 _ _ fact601 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact681 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic44 _ _ fact602 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact682 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic43 _ _ fact603 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact683 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1448 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact684 : ¬(Finite (sp16)) :=
  propLogic43 _ _ fact605 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact685 : Countable (sp16) :=
  propLogic44 _ _ fact606 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact686 : FirstCountableTopology (sp16) :=
  propLogic44 _ _ fact607 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact687 : SecondCountableTopology (sp16) :=
  propLogic44 _ _ fact608 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact688 : ¬(BaireSpace (sp16)) :=
  propLogic43 _ _ fact609 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact689 : T0Space (sp16) :=
  propLogic44 _ _ fact610 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact690 : TopologyByExample.TDSpace (sp44) :=
  propLogic44 _ _ fact611 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition691 : Nonempty (sp63) := by
  have h1466 : Nonempty TopologyByExample.KhalimskyLine := condition268
  let : Nonempty TopologyByExample.KhalimskyLine := h1466
  have h1465 : Nonempty (sp63) := inferInstance
  exact h1465
private theorem fact692 : ¬(T1Space (sp44)) :=
  have _h1467 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact693 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1470 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact694 : ¬(T2Space (sp44)) :=
  have _h1473 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact695 : TopologyByExample.DSpace (sp44) :=
  propLogic44 _ _ fact615 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic43 _ _ fact616 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact697 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic43 _ _ fact617 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact698 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic43 _ _ fact618 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact699 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic43 _ _ fact619 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact700 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic43 _ _ fact620 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact701 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic43 _ _ fact621 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact702 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic44 _ _ fact622 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact703 : CompactSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact704 : LocallyCompactSpace (sp44) :=
  propLogic44 _ _ fact624 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact705 : PrespectralSpace (sp44) :=
  propLogic44 _ _ fact625 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact706 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic44 _ _ fact626 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact707 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ fact627 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact708 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1502 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact709 : ¬(Finite (sp44)) :=
  propLogic43 _ _ fact629 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact710 : Countable (sp44) :=
  propLogic44 _ _ fact630 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact711 : FirstCountableTopology (sp44) :=
  propLogic44 _ _ fact631 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact712 : SecondCountableTopology (sp44) :=
  propLogic44 _ _ fact632 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact713 : ¬(BaireSpace (sp44)) :=
  propLogic43 _ _ fact633 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact714 : T0Space (sp44) :=
  propLogic44 _ _ fact634 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact715 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ fact635 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition716 : Nonempty (sp28) := by
  have h1520 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h1520
  have h1519 : Nonempty (sp28) := inferInstance
  exact h1519
private theorem fact717 : ¬(T1Space (sp8)) :=
  have _h1521 : Nonempty (sp28) := condition716
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1524 : Nonempty (sp28) := condition716
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact719 : ¬(T2Space (sp8)) :=
  have _h1527 : Nonempty (sp28) := condition716
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic43 _ _ fact639 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact640 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact641 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic43 _ _ fact642 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact724 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic44 _ _ fact643 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact725 : TopologyByExample.BSpace (sp8) :=
  propLogic44 _ _ fact645 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact726 : TopologyByExample.CSpace (sp8) :=
  propLogic44 _ _ fact647 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact727 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic44 _ _ fact648 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact728 : CompactSpace (sp8) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact729 : LocallyCompactSpace (sp8) :=
  propLogic44 _ _ fact650 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact730 : PrespectralSpace (sp8) :=
  propLogic44 _ _ fact651 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact731 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic44 _ _ fact653 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact654 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1556 : Nonempty (sp28) := condition716
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact734 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact656 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact735 : Countable (sp8) :=
  propLogic44 _ _ fact658 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact736 : FirstCountableTopology (sp8) :=
  propLogic44 _ _ fact659 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact737 : SecondCountableTopology (sp8) :=
  propLogic44 _ _ fact660 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact738 : ¬(BaireSpace (sp8)) :=
  propLogic43 _ _ fact661 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact739 : T0Space (sp8) :=
  propLogic44 _ _ fact662 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact740 : TopologyByExample.TDSpace (sp34) :=
  propLogic44 _ _ fact663 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition741 : Nonempty (sp57) := by
  have h1574 : Nonempty TopologyByExample.KhalimskyLine := condition268
  let : Nonempty TopologyByExample.KhalimskyLine := h1574
  have h1573 : Nonempty (sp57) := inferInstance
  exact h1573
private theorem fact742 : ¬(T1Space (sp34)) :=
  have _h1575 : Nonempty (sp57) := condition741
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1578 : Nonempty (sp57) := condition741
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact744 : ¬(T2Space (sp34)) :=
  have _h1581 : Nonempty (sp57) := condition741
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic43 _ _ Shared03.fact762 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic43 _ _ Shared03.fact775 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic43 _ _ Shared03.fact771 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact748 : AlexandrovDiscrete (sp34) :=
  propLogic44 _ _ fact664 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact749 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic44 _ _ Shared03.fact769 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact750 : TopologyByExample.BSpace (sp34) :=
  propLogic44 _ _ fact644 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact751 : TopologyByExample.CSpace (sp34) :=
  propLogic44 _ _ fact646 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact752 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic44 _ _ Shared03.fact761 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact753 : CompactSpace (sp34) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact754 : LocallyCompactSpace (sp34) :=
  propLogic44 _ _ Shared03.fact766 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact755 : PrespectralSpace (sp34) :=
  propLogic44 _ _ Shared03.fact760 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic44 _ _ fact652 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic43 _ _ Shared03.fact767 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1610 : Nonempty (sp57) := condition741
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact759 : ¬(Finite (sp34)) :=
  propLogic43 _ _ Shared03.fact763 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact760 : Countable (sp34) :=
  propLogic44 _ _ fact657 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact761 : FirstCountableTopology (sp34) :=
  propLogic44 _ _ Shared03.fact764 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact762 : SecondCountableTopology (sp34) :=
  propLogic44 _ _ Shared03.fact770 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact763 : ¬(BaireSpace (sp34)) :=
  propLogic43 _ _ Shared03.fact758 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact764 : T0Space (sp34) :=
  propLogic44 _ _ Shared03.fact772 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact417 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact766 : ¬(T1Space (sp29)) :=
  have _h1627 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1630 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact768 : ¬(T2Space (sp29)) :=
  have _h1633 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact769 : TopologyByExample.DSpace (sp29) :=
  propLogic44 _ _ Shared02.fact396 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact422 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact415 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact772 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic96 _ _ Shared02.fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ Shared02.fact411 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact376 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact378 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact386 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact777 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ fact5 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact778 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact779 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact780 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact381 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ Shared02.fact404 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1662 : Nonempty (sp56) := condition33
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact783 : ¬(Finite (sp29)) :=
  propLogic43 _ _ Shared02.fact398 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact784 : ¬(Countable (sp29)) :=
  propLogic43 _ _ Shared02.fact392 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact785 : ¬(FirstCountableTopology (sp29)) :=
  propLogic43 _ _ Shared02.fact400 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact786 : ¬(SecondCountableTopology (sp29)) :=
  propLogic43 _ _ Shared02.fact413 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact787 : BaireSpace (sp29) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact788 : T0Space (sp29) :=
  propLogic44 _ _ Shared02.fact420 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact789 : TopologyByExample.TDSpace (sp5) :=
  propLogic44 _ _ fact40 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition790 : Nonempty (sp65) := by
  have h1680 : Nonempty (sp65) := inferInstance
  exact h1680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition791 : Nonempty (sp23) := by
  have h1681 : Nonempty (sp65) := condition790
  let : Nonempty (sp65) := h1681
  have h1679 : Nonempty (sp23) := inferInstance
  exact h1679
private theorem fact792 : ¬(T1Space (sp5)) :=
  have _h1682 : Nonempty (sp23) := condition791
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact793 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1685 : Nonempty (sp23) := condition791
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact794 : ¬(T2Space (sp5)) :=
  have _h1688 : Nonempty (sp23) := condition791
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact795 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ fact50 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact796 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact52 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact797 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact798 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic96 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact799 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact800 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact801 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact802 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic44 _ _ fact60 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact803 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ fact62 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact804 : LocallyCompactSpace (sp5) :=
  propLogic44 _ _ fact64 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact805 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact65 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact806 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ fact67 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact68 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact808 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1717 : Nonempty (sp23) := condition791
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact809 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact70 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact810 : ¬(Countable (sp5)) :=
  propLogic43 _ _ fact71 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact811 : ¬(FirstCountableTopology (sp5)) :=
  propLogic43 _ _ fact72 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact812 : ¬(SecondCountableTopology (sp5)) :=
  propLogic43 _ _ fact73 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact813 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact814 : T0Space (sp5) :=
  propLogic44 _ _ fact77 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact815 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic43 _ _ fact78 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition816 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1735 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition817 : Nonempty (sp19) := by
  have h1736 : Nonempty TopologyByExample.SpecRealSpace := condition816
  let : Nonempty TopologyByExample.SpecRealSpace := h1736
  have h1734 : Nonempty (sp19) := inferInstance
  exact h1734
private theorem fact818 : ¬(T1Space (sp3)) :=
  have _h1737 : Nonempty (sp19) := condition817
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1740 : Nonempty (sp19) := condition817
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact820 : ¬(T2Space (sp3)) :=
  have _h1743 : Nonempty (sp19) := condition817
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact821 : TopologyByExample.DSpace (sp3) :=
  propLogic44 _ _ fact86 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact822 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ fact88 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact823 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ fact90 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact824 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic96 _ _ fact92 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact94 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact826 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic43 _ _ fact96 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact827 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic43 _ _ fact98 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact828 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic44 _ _ fact100 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact829 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ fact102 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact830 : LocallyCompactSpace (sp3) :=
  propLogic44 _ _ fact104 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact831 : ¬(PrespectralSpace (sp3)) :=
  propLogic43 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact832 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ fact108 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ fact110 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1772 : Nonempty (sp19) := condition817
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact835 : ¬(Finite (sp3)) :=
  propLogic43 _ _ fact114 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact836 : ¬(Countable (sp3)) :=
  propLogic43 _ _ fact116 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact837 : ¬(FirstCountableTopology (sp3)) :=
  propLogic43 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact838 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ fact120 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact839 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact840 : T0Space (sp3) :=
  propLogic44 _ _ fact124 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact841 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h1787 : Nonempty (sp66) := condition41
  have _h1788 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic46 _ _ _ Shared02.fact589 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact842 : ¬(T1Space (sp51)) :=
  have _h1791 : Nonempty (sp66) := condition41
  have _h1792 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic46 _ _ _ Shared02.fact676 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1795 : Nonempty (sp66) := condition41
  have _h1796 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic57 _ _ _ Shared00.fact227 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact844 : ¬(T2Space (sp51)) :=
  have _h1799 : Nonempty (sp66) := condition41
  have _h1800 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact231 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact845 : TopologyByExample.DSpace (sp51) :=
  propLogic15 _ _ _ Shared00.fact224 Shared02.fact660 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact846 : TopologyByExample.SoberSpace (sp51) :=
  propLogic15 _ _ _ Shared00.fact229 Shared02.fact565 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1809 : Nonempty (sp66) := condition41
  have _h1810 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact208 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact849 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1813 : Nonempty (sp66) := condition41
  have _h1814 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic58 _ _ _ _ _ Shared00.fact228 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1817 : Nonempty (sp66) := condition41
  have _h1818 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact207 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact851 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1821 : Nonempty (sp66) := condition41
  have _h1822 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared00.fact221 Shared02.fact574 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact853 : ¬(CompactSpace (sp51)) :=
  have _h1827 : Nonempty (sp66) := condition41
  have _h1828 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact854 : LocallyCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared00.fact220 Shared02.fact564 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact855 : ¬(PrespectralSpace (sp51)) :=
  have _h1833 : Nonempty (sp66) := condition41
  have _h1834 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact206 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact856 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1837 : Nonempty (sp66) := condition41
  have _h1838 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic56 _ _ _ _ _ Shared00.fact214 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1841 : Nonempty (sp66) := condition41
  have _h1842 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact225 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1845 : Nonempty (sp66) := condition41
  have _h1846 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact232 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact859 : ¬(Finite (sp51)) :=
  have _h1849 : Nonempty (sp66) := condition41
  have _h1850 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact226 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact860 : ¬(Countable (sp51)) :=
  have _h1853 : Nonempty (sp66) := condition41
  have _h1854 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact861 : ¬(FirstCountableTopology (sp51)) :=
  have _h1857 : Nonempty (sp66) := condition41
  propLogic40 _ _ Shared02.fact555 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact862 : ¬(SecondCountableTopology (sp51)) :=
  have _h1860 : Nonempty (sp66) := condition41
  propLogic40 _ _ Shared02.fact671 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact863 : BaireSpace (sp51) :=
  have _h1863 : Nonempty (sp66) := condition41
  have _h1864 : Nonempty TopologyByExample.SpecRealSpace := condition816
  propLogic60 _ _ _ _ _ _ _ Shared00.fact210 Shared02.fact564 Shared02.fact566 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact864 : T0Space (sp51) :=
  propLogic15 _ _ _ Shared00.fact230 Shared02.fact591 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact865 : TopologyByExample.TDSpace (sp54) :=
  propLogic44 _ _ Shared02.fact214 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact866 : ¬(T1Space (sp54)) :=
  have _h1871 : Nonempty (sp65) := condition790
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact867 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1874 : Nonempty (sp65) := condition790
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact868 : ¬(T2Space (sp54)) :=
  have _h1877 : Nonempty (sp65) := condition790
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact869 : TopologyByExample.DSpace (sp54) :=
  propLogic44 _ _ Shared02.fact225 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact870 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared03.fact283 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact871 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic44 _ _ fact870 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact872 : TopologyByExample.SoberSpace (sp54) :=
  propLogic44 _ _ Shared02.fact239 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact873 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic43 _ _ Shared02.fact195 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact874 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic43 _ _ Shared02.fact236 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact875 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact207 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact876 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact215 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact877 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic44 _ _ Shared02.fact220 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact878 : CompactSpace (sp54) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact879 : LocallyCompactSpace (sp54) :=
  propLogic44 _ _ Shared02.fact219 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact880 : ¬(PrespectralSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact206 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact881 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ Shared03.fact283 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact882 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic44 _ _ fact881 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact883 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic43 _ _ Shared02.fact235 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact884 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1910 : Nonempty (sp65) := condition790
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact885 : ¬(Finite (sp54)) :=
  propLogic43 _ _ Shared02.fact229 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact886 : ¬(Countable (sp54)) :=
  propLogic43 _ _ Shared02.fact224 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact887 : ¬(FirstCountableTopology (sp54)) :=
  propLogic43 _ _ Shared02.fact233 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact888 : ¬(SecondCountableTopology (sp54)) :=
  propLogic43 _ _ Shared02.fact238 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact889 : BaireSpace (sp54) :=
  propLogic44 _ _ Shared02.fact211 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact890 : T0Space (sp54) :=
  propLogic44 _ _ Shared02.fact241 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact891 : T2Space (sp65) :=
  propLogic107 _ _ _ Shared03.fact283 Shared03.fact284 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact892 : TopologyByExample.TDSpace (sp25) :=
  propLogic76 _ _ _ fact317 Shared01.fact487 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact893 : ¬(T1Space (sp25)) :=
  propLogic68 _ _ _ Shared01.fact489 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact894 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic68 _ _ _ Shared01.fact484 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact895 : ¬(T2Space (sp25)) :=
  propLogic68 _ _ _ Shared01.fact490 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact896 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic68 _ _ _ Shared01.fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact897 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic68 _ _ _ Shared01.fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact898 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic68 _ _ _ Shared01.fact486 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact899 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic67 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact900 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic67 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact901 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic67 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact902 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic67 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact903 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic67 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact904 : ¬(CompactSpace (sp25)) :=
  propLogic67 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact905 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic67 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact906 : ¬(PrespectralSpace (sp25)) :=
  propLogic67 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact907 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic68 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact908 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic67 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact909 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic67 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact910 : ¬(Finite (sp25)) :=
  propLogic67 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact911 : ¬(Countable (sp25)) :=
  propLogic67 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact912 : FirstCountableTopology (sp25) :=
  propLogic76 _ _ _ fact364 Shared01.fact483 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact913 : SecondCountableTopology (sp25) :=
  propLogic76 _ _ _ fact363 Shared01.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact914 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact915 : BaireSpace (sp25) :=
  propLogic76 _ _ _ fact914 Shared01.fact480 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact916 : T0Space (sp25) :=
  propLogic76 _ _ _ fact368 Shared01.fact488 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic68 _ _ _ Shared03.fact640 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact918 : ¬(T1Space (sp35)) :=
  propLogic68 _ _ _ Shared03.fact644 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic68 _ _ _ Shared03.fact633 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact920 : ¬(T2Space (sp35)) :=
  propLogic68 _ _ _ Shared03.fact646 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact921 : TopologyByExample.DSpace (sp35) :=
  propLogic76 _ _ _ fact374 Shared03.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact922 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact923 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic76 _ _ _ fact922 Shared03.fact647 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact924 : TopologyByExample.SoberSpace (sp35) :=
  propLogic76 _ _ _ fact338 Shared03.fact639 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact925 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic67 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic67 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic67 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic67 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact929 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic67 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(CompactSpace (sp35)) :=
  propLogic67 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic67 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(PrespectralSpace (sp35)) :=
  propLogic67 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic68 _ _ _ Shared03.fact619 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic67 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic67 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(Finite (sp35)) :=
  propLogic67 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(Countable (sp35)) :=
  propLogic67 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : FirstCountableTopology (sp35) :=
  propLogic76 _ _ _ fact364 Shared03.fact630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : SecondCountableTopology (sp35) :=
  propLogic76 _ _ _ fact363 Shared03.fact637 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : BaireSpace (sp35) :=
  propLogic76 _ _ _ fact914 Shared03.fact612 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : T0Space (sp35) :=
  propLogic76 _ _ _ fact368 Shared03.fact642 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : TopologyByExample.TDSpace (sp7) :=
  propLogic44 _ _ fact892 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition943 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2029 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2029
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition944 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2030 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition943
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2030
  have h2031 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2031
  have h2028 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2028
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition945 : Nonempty (sp25) := by
  have h2032 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition944
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2032
  have h2027 : Nonempty (sp25) := inferInstance
  exact h2027
private theorem fact946 : ¬(T1Space (sp7)) :=
  have _h2033 : Nonempty (sp25) := condition945
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2036 : Nonempty (sp25) := condition945
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact948 : ¬(T2Space (sp7)) :=
  have _h2039 : Nonempty (sp25) := condition945
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact949 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact896 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact950 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact897 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact951 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact898 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact899 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic43 _ _ fact900 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact901 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact902 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic43 _ _ fact903 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact957 : CompactSpace (sp7) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact958 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic43 _ _ fact905 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact959 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact906 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact960 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic43 _ _ fact907 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact908 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2068 : Nonempty (sp25) := condition945
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact963 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact910 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact964 : ¬(Countable (sp7)) :=
  propLogic43 _ _ fact911 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact965 : FirstCountableTopology (sp7) :=
  propLogic44 _ _ fact912 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact966 : SecondCountableTopology (sp7) :=
  propLogic44 _ _ fact913 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact967 : BaireSpace (sp7) :=
  propLogic44 _ _ fact915 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact968 : T0Space (sp7) :=
  propLogic44 _ _ fact916 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact969 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact917 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition970 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2087 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2087
  have h2088 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h2088
  have h2086 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2086
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition971 : Nonempty (sp35) := by
  have h2089 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition970
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2089
  have h2085 : Nonempty (sp35) := inferInstance
  exact h2085
private theorem fact972 : ¬(T1Space (sp13)) :=
  have _h2090 : Nonempty (sp35) := condition971
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2093 : Nonempty (sp35) := condition971
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact974 : ¬(T2Space (sp13)) :=
  have _h2096 : Nonempty (sp35) := condition971
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact975 : TopologyByExample.DSpace (sp13) :=
  propLogic44 _ _ fact921 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact976 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic44 _ _ fact923 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact977 : TopologyByExample.SoberSpace (sp13) :=
  propLogic44 _ _ fact924 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact978 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic43 _ _ fact925 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic43 _ _ fact926 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact927 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact928 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact982 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic43 _ _ fact929 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact983 : CompactSpace (sp13) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact984 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic43 _ _ fact931 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact985 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact932 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact986 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ fact933 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact934 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2125 : Nonempty (sp35) := condition971
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact989 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact936 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact990 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact937 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact991 : FirstCountableTopology (sp13) :=
  propLogic44 _ _ fact938 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact992 : SecondCountableTopology (sp13) :=
  propLogic44 _ _ fact939 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact993 : BaireSpace (sp13) :=
  propLogic44 _ _ fact940 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact994 : T0Space (sp13) :=
  propLogic44 _ _ fact941 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact995 : TopologyByExample.TDSpace (sp27) :=
  propLogic44 _ _ fact39 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition996 : Nonempty (sp50) := by
  have h2143 : Nonempty (sp66) := condition41
  let : Nonempty (sp66) := h2143
  have h2144 : Nonempty TopologyByExample.NatUpperSpace := condition42
  let : Nonempty TopologyByExample.NatUpperSpace := h2144
  have h2142 : Nonempty (sp50) := inferInstance
  exact h2142
private theorem fact997 : ¬(T1Space (sp27)) :=
  have _h2145 : Nonempty (sp50) := condition996
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact998 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2148 : Nonempty (sp50) := condition996
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact999 : ¬(T2Space (sp27)) :=
  have _h2151 : Nonempty (sp50) := condition996
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1000 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic43 _ _ fact49 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1001 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ fact51 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1002 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1003 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic96 _ _ fact169 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1004 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact170 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1005 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact171 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1006 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact172 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1007 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic44 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1008 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ fact61 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1009 : LocallyCompactSpace (sp27) :=
  propLogic44 _ _ fact63 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1010 : ¬(PrespectralSpace (sp27)) :=
  propLogic43 _ _ fact173 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1011 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic43 _ _ fact66 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact174 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2180 : Nonempty (sp50) := condition996
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1014 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact176 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1015 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact177 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1016 : FirstCountableTopology (sp27) :=
  propLogic44 _ _ fact179 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1017 : SecondCountableTopology (sp27) :=
  propLogic44 _ _ fact181 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1018 : BaireSpace (sp27) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1019 : T0Space (sp27) :=
  propLogic44 _ _ fact76 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1020 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact182 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1021 : Nonempty (sp32) := by
  have h2198 : Nonempty (sp66) := condition41
  let : Nonempty (sp66) := h2198
  have h2197 : Nonempty (sp32) := inferInstance
  exact h2197
private theorem fact1022 : ¬(T1Space (sp10)) :=
  have _h2199 : Nonempty (sp32) := condition1021
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1023 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2202 : Nonempty (sp32) := condition1021
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1024 : ¬(T2Space (sp10)) :=
  have _h2205 : Nonempty (sp32) := condition1021
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1025 : TopologyByExample.DSpace (sp10) :=
  propLogic44 _ _ fact186 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic43 _ _ fact187 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic43 _ _ fact188 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic96 _ _ fact189 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact190 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact191 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic43 _ _ fact192 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic44 _ _ fact193 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1033 : ¬(CompactSpace (sp10)) :=
  propLogic43 _ _ fact194 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1034 : LocallyCompactSpace (sp10) :=
  propLogic44 _ _ fact195 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1035 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact196 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1036 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact197 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact198 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2234 : Nonempty (sp32) := condition1021
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1039 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact200 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1040 : ¬(Countable (sp10)) :=
  propLogic43 _ _ fact201 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1041 : FirstCountableTopology (sp10) :=
  propLogic44 _ _ fact202 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1042 : SecondCountableTopology (sp10) :=
  propLogic44 _ _ fact203 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1043 : BaireSpace (sp10) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1044 : T0Space (sp10) :=
  propLogic44 _ _ fact205 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1045 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h2249 : Nonempty (sp66) := condition41
  have _h2250 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic46 _ _ _ Shared03.fact370 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1046 : ¬(T1Space (sp48)) :=
  have _h2253 : Nonempty (sp66) := condition41
  have _h2254 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic46 _ _ _ Shared03.fact643 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2257 : Nonempty (sp66) := condition41
  have _h2258 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic57 _ _ _ Shared00.fact227 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1048 : ¬(T2Space (sp48)) :=
  have _h2261 : Nonempty (sp66) := condition41
  have _h2262 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact231 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1049 : TopologyByExample.DSpace (sp48) :=
  propLogic15 _ _ _ Shared00.fact224 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp48) :=
  propLogic15 _ _ _ Shared00.fact229 Shared03.fact348 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1051 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1052 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2271 : Nonempty (sp66) := condition41
  have _h2272 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact208 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1053 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2275 : Nonempty (sp66) := condition41
  have _h2276 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic58 _ _ _ _ _ Shared00.fact228 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1054 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2279 : Nonempty (sp66) := condition41
  have _h2280 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact207 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1055 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2283 : Nonempty (sp66) := condition41
  have _h2284 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1056 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic15 _ _ _ Shared00.fact221 Shared03.fact360 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1057 : ¬(CompactSpace (sp48)) :=
  have _h2289 : Nonempty (sp66) := condition41
  have _h2290 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1058 : LocallyCompactSpace (sp48) :=
  propLogic15 _ _ _ Shared00.fact220 Shared03.fact346 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1059 : ¬(PrespectralSpace (sp48)) :=
  have _h2295 : Nonempty (sp66) := condition41
  have _h2296 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact206 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1060 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2299 : Nonempty (sp66) := condition41
  have _h2300 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic56 _ _ _ _ _ Shared00.fact214 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1061 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2303 : Nonempty (sp66) := condition41
  have _h2304 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact225 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1062 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2307 : Nonempty (sp66) := condition41
  have _h2308 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact232 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1063 : ¬(Finite (sp48)) :=
  have _h2311 : Nonempty (sp66) := condition41
  have _h2312 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact226 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1064 : ¬(Countable (sp48)) :=
  have _h2315 : Nonempty (sp66) := condition41
  have _h2316 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1065 : FirstCountableTopology (sp48) :=
  propLogic15 _ _ _ fact178 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1066 : SecondCountableTopology (sp48) :=
  propLogic15 _ _ _ fact180 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1067 : BaireSpace (sp48) :=
  have _h2323 : Nonempty (sp66) := condition41
  have _h2324 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  propLogic60 _ _ _ _ _ _ _ Shared00.fact210 Shared03.fact346 Shared03.fact349 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1068 : T0Space (sp48) :=
  propLogic15 _ _ _ Shared00.fact230 Shared03.fact372 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1069 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ Shared00.fact212 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1070 : ¬(T1Space (sp52)) :=
  have _h2331 : Nonempty (sp66) := condition41
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2334 : Nonempty (sp66) := condition41
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1072 : ¬(T2Space (sp52)) :=
  have _h2337 : Nonempty (sp66) := condition41
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1073 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ Shared00.fact224 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1074 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic37 _ _ fact13 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1075 : TopologyByExample.SoberSpace (sp52) :=
  propLogic37 _ _ Shared00.fact229 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ Shared00.fact208 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic98 _ _ _ Shared00.fact228 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact207 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact213 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1080 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ Shared00.fact221 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1081 : ¬(CompactSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact217 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1082 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ Shared00.fact220 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1083 : ¬(PrespectralSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact206 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact214 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic38 _ _ Shared00.fact225 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2366 : Nonempty (sp66) := condition41
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1087 : ¬(Finite (sp52)) :=
  propLogic38 _ _ Shared00.fact226 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1088 : ¬(Countable (sp52)) :=
  propLogic38 _ _ Shared00.fact223 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1089 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ fact178 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1090 : SecondCountableTopology (sp52) :=
  propLogic37 _ _ fact180 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1091 : BaireSpace (sp52) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1092 : T0Space (sp52) :=
  propLogic37 _ _ Shared00.fact230 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact254 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1094 : Nonempty (sp9) := by
  have h2384 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition471
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2384
  have h2383 : Nonempty (sp9) := inferInstance
  exact h2383
private theorem fact1095 : ¬(T1Space (sp0)) :=
  have _h2385 : Nonempty (sp9) := condition1094
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2388 : Nonempty (sp9) := condition1094
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1097 : ¬(T2Space (sp0)) :=
  have _h2391 : Nonempty (sp9) := condition1094
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1098 : TopologyByExample.DSpace (sp0) :=
  propLogic44 _ _ fact259 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact260 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact261 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic96 _ _ fact262 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact263 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact264 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact265 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1105 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic44 _ _ fact267 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1106 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ fact271 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1107 : LocallyCompactSpace (sp0) :=
  propLogic44 _ _ fact273 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1108 : PrespectralSpace (sp0) :=
  propLogic44 _ _ fact275 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1109 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact277 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact279 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2420 : Nonempty (sp9) := condition1094
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1112 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact281 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1113 : ¬(Countable (sp0)) :=
  propLogic43 _ _ fact283 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1114 : FirstCountableTopology (sp0) :=
  propLogic44 _ _ fact285 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1115 : SecondCountableTopology (sp0) :=
  propLogic44 _ _ fact287 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1116 : BaireSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1117 : T0Space (sp0) :=
  propLogic44 _ _ fact290 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1118 : TopologyByExample.TDSpace (sp12) :=
  propLogic44 _ _ fact291 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1119 : Nonempty (sp36) := by
  have h2438 : Nonempty TopologyByExample.KhalimskyLine := condition268
  let : Nonempty TopologyByExample.KhalimskyLine := h2438
  have h2437 : Nonempty (sp36) := inferInstance
  exact h2437
private theorem fact1120 : ¬(T1Space (sp12)) :=
  have _h2439 : Nonempty (sp36) := condition1119
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2442 : Nonempty (sp36) := condition1119
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1122 : ¬(T2Space (sp12)) :=
  have _h2445 : Nonempty (sp36) := condition1119
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1123 : TopologyByExample.DSpace (sp12) :=
  propLogic44 _ _ fact295 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1124 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact296 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1125 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact297 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1126 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic96 _ _ fact298 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact299 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1128 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact300 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact301 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1130 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic44 _ _ fact302 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1131 : ¬(CompactSpace (sp12)) :=
  propLogic43 _ _ fact303 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1132 : LocallyCompactSpace (sp12) :=
  propLogic44 _ _ fact304 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1133 : PrespectralSpace (sp12) :=
  propLogic44 _ _ fact305 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1134 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ fact306 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1135 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ fact307 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2474 : Nonempty (sp36) := condition1119
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1137 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact309 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1138 : ¬(Countable (sp12)) :=
  propLogic43 _ _ fact310 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1139 : FirstCountableTopology (sp12) :=
  propLogic44 _ _ fact311 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1140 : SecondCountableTopology (sp12) :=
  propLogic44 _ _ fact312 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1141 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1142 : T0Space (sp12) :=
  propLogic44 _ _ fact314 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1143 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1144 : ¬(T1Space (sp24)) :=
  propLogic95 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1146 : ¬(T2Space (sp24)) :=
  propLogic95 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1147 : TopologyByExample.DSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact347 fact258 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1148 : TopologyByExample.SoberSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact58 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1148 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1150 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact349 fact1149 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1151 : TopologyByExample.SoberSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact348 fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic95 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2510 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2511 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic73 _ _ _ _ _ Shared03.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic94 _ _ _ fact1153 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2516 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2517 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic94 _ _ _ fact1155 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2522 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2523 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic94 _ _ _ fact1157 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1159 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact360 fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1160 : ¬(CompactSpace (sp24)) :=
  propLogic94 _ _ _ fact270 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1161 : LocallyCompactSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact346 fact272 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1162 : PrespectralSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact357 fact274 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic94 _ _ _ fact276 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic94 _ _ _ fact278 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1166 : ¬(Finite (sp24)) :=
  propLogic95 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1167 : ¬(Countable (sp24)) :=
  propLogic94 _ _ _ fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1168 : FirstCountableTopology (sp24) :=
  propLogic93 _ _ _ Shared03.fact365 fact284 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1169 : SecondCountableTopology (sp24) :=
  propLogic93 _ _ _ Shared03.fact364 fact286 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1170 : BaireSpace (sp49) :=
  have _h2550 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2551 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic79 _ _ _ _ _ _ _ Shared03.fact33 Shared03.fact340 Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1171 : BaireSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact823 fact1170 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1172 : T0Space (sp24) :=
  propLogic93 _ _ _ Shared03.fact372 fact289 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1173 : TopologyByExample.TDSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact61 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1174 : ¬(T1Space (sp49)) :=
  have _h2559 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2560 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic67 _ _ _ Shared03.fact63 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2563 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2564 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic71 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1176 : ¬(T2Space (sp49)) :=
  have _h2567 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2568 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2571 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2572 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1178 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2575 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2576 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1179 : ¬(Finite (sp49)) :=
  have _h2579 : Nonempty TopologyByExample.KhalimskyLine := condition268
  have _h2580 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition269
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1180 : TopologyByExample.TDSpace (sp55) :=
  propLogic47 _ _ _ fact317 Shared01.fact211 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1181 : ¬(T1Space (sp55)) :=
  propLogic46 _ _ _ Shared03.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact874 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1183 : ¬(T2Space (sp55)) :=
  propLogic46 _ _ _ Shared03.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1184 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact831 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1185 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1186 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact841 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic48 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic48 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic48 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic48 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1191 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic48 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1192 : ¬(CompactSpace (sp55)) :=
  propLogic48 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1193 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic48 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1194 : ¬(PrespectralSpace (sp55)) :=
  propLogic48 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1195 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic47 _ _ _ fact349 Shared03.fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1196 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic48 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic48 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1198 : ¬(Finite (sp55)) :=
  propLogic48 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1199 : ¬(Countable (sp55)) :=
  propLogic48 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1200 : FirstCountableTopology (sp55) :=
  propLogic47 _ _ _ fact364 Shared03.fact834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1201 : SecondCountableTopology (sp55) :=
  propLogic47 _ _ _ fact363 Shared03.fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1202 : BaireSpace (sp55) :=
  propLogic47 _ _ _ fact914 Shared03.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1203 : T0Space (sp55) :=
  propLogic47 _ _ _ fact368 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1204 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic43 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1205 : ¬(T1Space (sp18)) :=
  have _h2633 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2636 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1207 : ¬(T2Space (sp18)) :=
  have _h2639 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1208 : TopologyByExample.DSpace (sp18) :=
  propLogic44 _ _ fact375 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1209 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic43 _ _ fact376 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1210 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ fact377 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic96 _ _ fact378 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1212 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic97 _ _ _ fact379 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1213 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact380 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1214 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact381 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1215 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact382 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1216 : ¬(CompactSpace (sp18)) :=
  propLogic43 _ _ fact383 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1217 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact384 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1218 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact385 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1219 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic44 _ _ fact386 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact387 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2668 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1222 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact389 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1223 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1224 : FirstCountableTopology (sp18) :=
  propLogic44 _ _ fact391 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1225 : SecondCountableTopology (sp18) :=
  propLogic44 _ _ fact392 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1226 : BaireSpace (sp18) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1227 : T0Space (sp18) :=
  propLogic44 _ _ fact394 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1228 : TopologyByExample.TDSpace (sp45) :=
  propLogic44 _ _ fact419 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1229 : ¬(T1Space (sp45)) :=
  have _h2685 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2688 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1231 : ¬(T2Space (sp45)) :=
  have _h2691 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1232 : TopologyByExample.DSpace (sp45) :=
  propLogic44 _ _ fact423 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1233 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic43 _ _ fact424 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1234 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic43 _ _ fact425 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1235 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic96 _ _ fact426 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic97 _ _ _ fact427 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1237 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic43 _ _ fact428 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1238 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic43 _ _ fact429 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1239 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic43 _ _ fact430 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1240 : ¬(CompactSpace (sp45)) :=
  propLogic43 _ _ fact431 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1241 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic43 _ _ fact432 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1242 : ¬(PrespectralSpace (sp45)) :=
  propLogic43 _ _ fact433 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1243 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic44 _ _ fact434 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1244 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic43 _ _ fact435 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2720 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1246 : ¬(Finite (sp45)) :=
  propLogic43 _ _ fact437 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1247 : ¬(Countable (sp45)) :=
  propLogic43 _ _ fact438 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1248 : FirstCountableTopology (sp45) :=
  propLogic44 _ _ fact439 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1249 : SecondCountableTopology (sp45) :=
  propLogic44 _ _ fact440 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1250 : BaireSpace (sp45) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1251 : T0Space (sp45) :=
  propLogic44 _ _ fact442 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1252 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1253 : ¬(T1Space (sp58)) :=
  propLogic46 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1255 : ¬(T2Space (sp58)) :=
  propLogic46 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1256 : TopologyByExample.DSpace (sp58) :=
  propLogic47 _ _ _ fact374 Shared03.fact347 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1257 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic47 _ _ _ fact922 Shared03.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1258 : TopologyByExample.SoberSpace (sp58) :=
  propLogic47 _ _ _ fact338 Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic48 _ _ _ fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic48 _ _ _ fact329 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic48 _ _ _ fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic48 _ _ _ fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1263 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic48 _ _ _ fact339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1264 : ¬(CompactSpace (sp58)) :=
  propLogic48 _ _ _ fact343 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic48 _ _ _ fact333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : ¬(PrespectralSpace (sp58)) :=
  propLogic48 _ _ _ fact346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1267 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic47 _ _ _ fact349 Shared03.fact787 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic48 _ _ _ fact351 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic48 _ _ _ fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : ¬(Finite (sp58)) :=
  propLogic48 _ _ _ fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : ¬(Countable (sp58)) :=
  propLogic48 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : FirstCountableTopology (sp58) :=
  propLogic47 _ _ _ fact364 Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : SecondCountableTopology (sp58) :=
  propLogic47 _ _ _ fact363 Shared03.fact364 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : BaireSpace (sp58) :=
  propLogic47 _ _ _ fact914 Shared03.fact823 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : T0Space (sp58) :=
  propLogic47 _ _ _ fact368 Shared03.fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : TopologyByExample.TDSpace (sp31) :=
  propLogic44 _ _ fact1180 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1277 : Nonempty (sp55) := by
  have h2786 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition943
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2786
  have h2785 : Nonempty (sp55) := inferInstance
  exact h2785
private theorem fact1278 : ¬(T1Space (sp31)) :=
  have _h2787 : Nonempty (sp55) := condition1277
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2790 : Nonempty (sp55) := condition1277
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1280 : ¬(T2Space (sp31)) :=
  have _h2793 : Nonempty (sp55) := condition1277
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1281 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic43 _ _ fact1184 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1282 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact1185 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1283 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact1186 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1284 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic43 _ _ fact1187 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1285 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic43 _ _ fact1188 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact1189 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact1190 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1288 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic43 _ _ fact1191 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1289 : CompactSpace (sp31) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1290 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic43 _ _ fact1193 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1291 : ¬(PrespectralSpace (sp31)) :=
  propLogic43 _ _ fact1194 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1292 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic44 _ _ fact1195 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact1196 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2822 : Nonempty (sp55) := condition1277
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1295 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact1198 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1296 : ¬(Countable (sp31)) :=
  propLogic43 _ _ fact1199 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1297 : FirstCountableTopology (sp31) :=
  propLogic44 _ _ fact1200 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1298 : SecondCountableTopology (sp31) :=
  propLogic44 _ _ fact1201 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1299 : BaireSpace (sp31) :=
  propLogic44 _ _ fact1202 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1300 : T0Space (sp31) :=
  propLogic44 _ _ fact1203 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1301 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic38 _ _ fact468 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1302 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1301 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1303 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic38 _ _ fact477 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1304 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1303 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1305 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1306 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2849 : Nonempty (sp41) := condition472
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1307 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic40 _ _ fact1306 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1308 : ¬(T2Space (sp4)) :=
  propLogic21 _ _ _ fact1305 fact1307 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1309 : TopologyByExample.DSpace (sp4) :=
  propLogic37 _ _ fact476 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1310 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic38 _ _ fact478 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1311 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic40 _ _ fact479 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1312 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact480 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1313 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic38 _ _ fact481 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1314 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic38 _ _ fact482 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1315 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic38 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1316 : CompactSpace (sp4) :=
  propLogic37 _ _ fact484 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1317 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic38 _ _ fact485 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1318 : ¬(PrespectralSpace (sp4)) :=
  propLogic38 _ _ fact486 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1319 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic37 _ _ fact487 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1320 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic38 _ _ fact488 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1321 : PreconnectedSpace (sp4) :=
  propLogic3 _ _ fact1305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1322 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1320 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic11 _ _ _ fact1321 fact1322 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1324 : ¬(Finite (sp4)) :=
  propLogic38 _ _ fact490 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1325 : ¬(Countable (sp4)) :=
  propLogic38 _ _ fact491 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1326 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ fact492 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1327 : SecondCountableTopology (sp4) :=
  propLogic37 _ _ fact493 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1328 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1329 : T0Space (sp4) :=
  propLogic37 _ _ fact495 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1330 : TopologyByExample.TDSpace (sp22) :=
  propLogic37 _ _ fact496 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1331 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1332 : PreconnectedSpace (sp22) :=
  propLogic3 _ _ fact1331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1333 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1334 : PreconnectedSpace (sp47) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1335 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic68 _ _ _ Shared01.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1336 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic112 _ _ fact1335 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1337 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic68 _ _ _ Shared01.fact116 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1338 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic43 _ _ fact1337 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1339 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic114 _ _ _ _ fact498 fact1336 fact1338 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1340 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic91 _ _ _ fact1334 fact1339 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1341 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1340 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1342 : ¬(T1Space (sp22)) :=
  propLogic72 _ _ _ _ fact1332 fact1333 fact1341 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic38 _ _ fact502 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1343 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h2928 : Nonempty (sp64) := condition497
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1346 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic40 _ _ fact1345 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1347 : ¬(T2Space (sp22)) :=
  propLogic21 _ _ _ fact1331 fact1346 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1348 : TopologyByExample.DSpace (sp22) :=
  propLogic37 _ _ fact501 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic38 _ _ fact503 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic40 _ _ fact504 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1351 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact505 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic38 _ _ fact506 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic38 _ _ fact507 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1354 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic38 _ _ fact508 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1355 : CompactSpace (sp22) :=
  propLogic37 _ _ fact509 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1356 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic38 _ _ fact510 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1357 : ¬(PrespectralSpace (sp22)) :=
  propLogic38 _ _ fact511 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1358 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic37 _ _ fact512 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1359 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic38 _ _ fact513 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1360 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1359 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic11 _ _ _ fact1332 fact1360 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1362 : ¬(Finite (sp22)) :=
  propLogic38 _ _ fact515 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1363 : ¬(Countable (sp22)) :=
  propLogic38 _ _ fact516 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1364 : FirstCountableTopology (sp22) :=
  propLogic37 _ _ fact517 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1365 : SecondCountableTopology (sp22) :=
  propLogic37 _ _ fact518 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1366 : BaireSpace (sp22) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1367 : T0Space (sp22) :=
  propLogic37 _ _ fact520 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1368 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic43 _ _ fact1252 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1369 : Nonempty (sp58) := by
  have h2976 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h2976
  have h2975 : Nonempty (sp58) := inferInstance
  exact h2975
private theorem fact1370 : ¬(T1Space (sp37)) :=
  have _h2977 : Nonempty (sp58) := condition1369
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2980 : Nonempty (sp58) := condition1369
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1372 : ¬(T2Space (sp37)) :=
  have _h2983 : Nonempty (sp58) := condition1369
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1373 : TopologyByExample.DSpace (sp37) :=
  propLogic44 _ _ fact1256 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic44 _ _ fact1257 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1375 : TopologyByExample.SoberSpace (sp37) :=
  propLogic44 _ _ fact1258 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic43 _ _ fact1259 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic43 _ _ fact1260 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic43 _ _ fact1261 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic43 _ _ fact1262 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1380 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic43 _ _ fact1263 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1381 : CompactSpace (sp37) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1382 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic43 _ _ fact1265 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1383 : ¬(PrespectralSpace (sp37)) :=
  propLogic43 _ _ fact1266 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1384 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic44 _ _ fact1267 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ fact1268 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3012 : Nonempty (sp58) := condition1369
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1387 : ¬(Finite (sp37)) :=
  propLogic43 _ _ fact1270 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1388 : ¬(Countable (sp37)) :=
  propLogic43 _ _ fact1271 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1389 : FirstCountableTopology (sp37) :=
  propLogic44 _ _ fact1272 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1390 : SecondCountableTopology (sp37) :=
  propLogic44 _ _ fact1273 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1391 : BaireSpace (sp37) :=
  propLogic44 _ _ fact1274 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1392 : T0Space (sp37) :=
  propLogic44 _ _ fact1275 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1393 : TopologyByExample.TDSpace (sp62) :=
  propLogic44 _ _ fact317 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1394 : TopologyByExample.UltraconnectedSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1395 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic43 _ _ fact326 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1396 : ¬(IndiscreteTopology (sp62)) :=
  propLogic0 _ _ fact1395 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1397 : ¬(R0Space (sp62)) :=
  propLogic10 _ _ _ fact1394 fact1396 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp62)))
private theorem fact1398 : ¬(T1Space (sp62)) :=
  propLogic1 _ _ fact1397 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp62)))
private theorem fact1399 : FirstCountableTopology (sp62) :=
  propLogic44 _ _ fact364 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1400 : WeaklyLocallyCompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1401 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1402 : ¬(TopologyByExample.SemiregularSpace (sp62)) :=
  propLogic96 _ _ fact1401 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1403 : ¬(RegularSpace (sp62)) :=
  propLogic0 _ _ fact1402 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp62)))
private theorem fact1404 : ¬(T2Space (sp62)) :=
  propLogic77 _ _ _ fact1400 fact1403 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp62)))
private theorem fact1405 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic11 _ _ _ fact1399 fact1404 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp62)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic0 _ _ fact1405 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1407 : TopologyByExample.DSpace (sp62) :=
  propLogic44 _ _ fact374 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1408 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic44 _ _ fact922 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1409 : TopologyByExample.SoberSpace (sp62) :=
  propLogic44 _ _ fact338 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1410 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic43 _ _ fact327 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1411 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic43 _ _ fact329 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1412 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic43 _ _ fact335 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1413 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic43 _ _ fact334 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1414 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic43 _ _ fact339 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1415 : CompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1416 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic43 _ _ fact333 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1417 : ¬(PrespectralSpace (sp62)) :=
  propLogic43 _ _ fact346 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1418 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic44 _ _ fact349 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1419 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic43 _ _ fact351 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1420 : PreconnectedSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic11 _ _ _ fact1420 fact1396 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1422 : ¬(Finite (sp62)) :=
  propLogic43 _ _ fact358 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1423 : ¬(Countable (sp62)) :=
  propLogic43 _ _ fact361 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1424 : SecondCountableTopology (sp62) :=
  propLogic44 _ _ fact363 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1425 : BaireSpace (sp62) :=
  propLogic44 _ _ fact914 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1426 : T0Space (sp62) :=
  propLogic44 _ _ fact368 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic43 _ _ fact539 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty (sp14) := by
  have h3096 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h3096
  have h3095 : Nonempty (sp14) := inferInstance
  exact h3095
private theorem fact1429 : ¬(T1Space (sp1)) :=
  have _h3097 : Nonempty (sp14) := condition1428
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3100 : Nonempty (sp14) := condition1428
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1431 : ¬(T2Space (sp1)) :=
  have _h3103 : Nonempty (sp14) := condition1428
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1432 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic43 _ _ fact544 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ fact546 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1434 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ fact548 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic96 _ _ fact549 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1436 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact551 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1437 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic43 _ _ fact553 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1438 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic43 _ _ fact555 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1439 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic44 _ _ fact557 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1440 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ fact559 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1441 : LocallyCompactSpace (sp1) :=
  propLogic44 _ _ fact561 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1442 : PrespectralSpace (sp1) :=
  propLogic44 _ _ fact563 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1443 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic44 _ _ fact565 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3132 : Nonempty (sp14) := condition1428
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1446 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1447 : Countable (sp1) :=
  propLogic44 _ _ fact571 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1448 : FirstCountableTopology (sp1) :=
  propLogic44 _ _ fact573 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1449 : SecondCountableTopology (sp1) :=
  propLogic44 _ _ fact575 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1450 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1451 : T0Space (sp1) :=
  propLogic44 _ _ fact579 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1452 : TopologyByExample.TDSpace (sp17) :=
  propLogic44 _ _ fact580 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1453 : Nonempty (sp40) := by
  have h3150 : Nonempty TopologyByExample.KhalimskyLine := condition268
  let : Nonempty TopologyByExample.KhalimskyLine := h3150
  have h3149 : Nonempty (sp40) := inferInstance
  exact h3149
private theorem fact1454 : ¬(T1Space (sp17)) :=
  have _h3151 : Nonempty (sp40) := condition1453
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3154 : Nonempty (sp40) := condition1453
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1456 : ¬(T2Space (sp17)) :=
  have _h3157 : Nonempty (sp40) := condition1453
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1457 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic43 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1458 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1459 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact547 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1460 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic96 _ _ fact584 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic97 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1462 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact552 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1463 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact554 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1464 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic44 _ _ fact556 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1465 : ¬(CompactSpace (sp17)) :=
  propLogic43 _ _ fact558 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1466 : LocallyCompactSpace (sp17) :=
  propLogic44 _ _ fact560 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1467 : PrespectralSpace (sp17) :=
  propLogic44 _ _ fact562 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1468 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic44 _ _ fact564 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact566 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3186 : Nonempty (sp40) := condition1453
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1471 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact586 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1472 : Countable (sp17) :=
  propLogic44 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1473 : FirstCountableTopology (sp17) :=
  propLogic44 _ _ fact572 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1474 : SecondCountableTopology (sp17) :=
  propLogic44 _ _ fact574 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1475 : BaireSpace (sp17) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1476 : T0Space (sp17) :=
  propLogic44 _ _ fact578 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic43 _ _ fact587 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1478 : ¬(T1Space (sp15)) :=
  have _h3203 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3206 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1480 : ¬(T2Space (sp15)) :=
  have _h3209 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1481 : TopologyByExample.DSpace (sp15) :=
  propLogic44 _ _ fact591 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic43 _ _ fact592 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic43 _ _ fact593 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic96 _ _ fact594 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact595 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic43 _ _ fact596 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic43 _ _ fact597 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1488 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic44 _ _ fact598 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1489 : ¬(CompactSpace (sp15)) :=
  propLogic43 _ _ fact599 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1490 : LocallyCompactSpace (sp15) :=
  propLogic44 _ _ fact600 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1491 : PrespectralSpace (sp15) :=
  propLogic44 _ _ fact601 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1492 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic44 _ _ fact602 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ fact603 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3238 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1495 : ¬(Finite (sp15)) :=
  propLogic43 _ _ fact605 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1496 : Countable (sp15) :=
  propLogic44 _ _ fact606 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1497 : FirstCountableTopology (sp15) :=
  propLogic44 _ _ fact607 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1498 : SecondCountableTopology (sp15) :=
  propLogic44 _ _ fact608 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1499 : BaireSpace (sp15) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1500 : T0Space (sp15) :=
  propLogic44 _ _ fact610 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1501 : TopologyByExample.TDSpace (sp42) :=
  propLogic44 _ _ fact611 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1502 : ¬(T1Space (sp42)) :=
  have _h3255 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3258 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1504 : ¬(T2Space (sp42)) :=
  have _h3261 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1505 : TopologyByExample.DSpace (sp42) :=
  propLogic44 _ _ fact615 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ fact616 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ fact617 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic96 _ _ fact618 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic97 _ _ _ fact619 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ fact620 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ fact621 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic44 _ _ fact622 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1513 : ¬(CompactSpace (sp42)) :=
  propLogic43 _ _ fact623 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1514 : LocallyCompactSpace (sp42) :=
  propLogic44 _ _ fact624 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1515 : PrespectralSpace (sp42) :=
  propLogic44 _ _ fact625 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic44 _ _ fact626 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic43 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3290 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1519 : ¬(Finite (sp42)) :=
  propLogic43 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1520 : Countable (sp42) :=
  propLogic44 _ _ fact630 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1521 : FirstCountableTopology (sp42) :=
  propLogic44 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1522 : SecondCountableTopology (sp42) :=
  propLogic44 _ _ fact632 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1523 : BaireSpace (sp42) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1524 : T0Space (sp42) :=
  propLogic44 _ _ fact634 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1525 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact347 Shared03.fact45 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1526 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact349 Shared03.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1527 : TopologyByExample.SoberSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact348 Shared03.fact58 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1528 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact253 Shared03.fact56 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1529 : BaireSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact823 Shared03.fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1530 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ fact665 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1531 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1530 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic38 _ _ fact671 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1532 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1534 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1535 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3327 : Nonempty (sp39) := condition666
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1536 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic40 _ _ fact1535 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1537 : ¬(T2Space (sp2)) :=
  propLogic21 _ _ _ fact1534 fact1536 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1538 : TopologyByExample.DSpace (sp2) :=
  propLogic37 _ _ fact670 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1539 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic38 _ _ fact672 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1540 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic40 _ _ fact673 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1541 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact674 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1542 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic38 _ _ fact675 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1543 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic38 _ _ fact676 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1544 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic37 _ _ fact677 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1545 : CompactSpace (sp2) :=
  propLogic37 _ _ fact678 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1546 : LocallyCompactSpace (sp2) :=
  propLogic37 _ _ fact679 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1547 : PrespectralSpace (sp2) :=
  propLogic37 _ _ fact680 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1548 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic37 _ _ fact681 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ fact682 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1550 : PreconnectedSpace (sp2) :=
  propLogic3 _ _ fact1534 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1551 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1549 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic11 _ _ _ fact1550 fact1551 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1553 : ¬(Finite (sp2)) :=
  propLogic38 _ _ fact684 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1554 : Countable (sp2) :=
  propLogic37 _ _ fact685 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1555 : FirstCountableTopology (sp2) :=
  propLogic37 _ _ fact686 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1556 : SecondCountableTopology (sp2) :=
  propLogic37 _ _ fact687 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1557 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1558 : T0Space (sp2) :=
  propLogic37 _ _ fact689 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1559 : TopologyByExample.TDSpace (sp21) :=
  propLogic37 _ _ fact690 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1560 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1561 : PreconnectedSpace (sp21) :=
  propLogic3 _ _ fact1560 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1562 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1563 : PreconnectedSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1564 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic68 _ _ _ Shared01.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1565 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic112 _ _ fact1564 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1566 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic68 _ _ _ Shared01.fact116 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1567 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic43 _ _ fact1566 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1568 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic114 _ _ _ _ fact692 fact1565 fact1567 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1569 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic91 _ _ _ fact1563 fact1568 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1570 : ¬(Subsingleton (sp21)) :=
  propLogic1 _ _ fact1569 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1571 : ¬(T1Space (sp21)) :=
  propLogic72 _ _ _ _ fact1561 fact1562 fact1570 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1572 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic38 _ _ fact696 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1572 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1574 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3406 : Nonempty (sp63) := condition691
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1575 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic40 _ _ fact1574 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1576 : ¬(T2Space (sp21)) :=
  propLogic21 _ _ _ fact1560 fact1575 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1577 : TopologyByExample.DSpace (sp21) :=
  propLogic37 _ _ fact695 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1578 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic38 _ _ fact697 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic40 _ _ fact698 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic98 _ _ _ fact699 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic38 _ _ fact700 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic38 _ _ fact701 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic37 _ _ fact702 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1584 : CompactSpace (sp21) :=
  propLogic37 _ _ fact703 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1585 : LocallyCompactSpace (sp21) :=
  propLogic37 _ _ fact704 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1586 : PrespectralSpace (sp21) :=
  propLogic37 _ _ fact705 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic37 _ _ fact706 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic38 _ _ fact707 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1589 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1588 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic11 _ _ _ fact1561 fact1589 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1591 : ¬(Finite (sp21)) :=
  propLogic38 _ _ fact709 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1592 : Countable (sp21) :=
  propLogic37 _ _ fact710 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1593 : FirstCountableTopology (sp21) :=
  propLogic37 _ _ fact711 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1594 : SecondCountableTopology (sp21) :=
  propLogic37 _ _ fact712 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1595 : BaireSpace (sp21) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1596 : T0Space (sp21) :=
  propLogic37 _ _ fact714 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1597 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ Shared00.fact1107 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1598 : Nonempty (sp53) := by
  have h3454 : Nonempty TopologyByExample.NatTopScottSpace := condition470
  let : Nonempty TopologyByExample.NatTopScottSpace := h3454
  have h3453 : Nonempty (sp53) := inferInstance
  exact h3453
private theorem fact1599 : ¬(T1Space (sp30)) :=
  have _h3455 : Nonempty (sp53) := condition1598
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1600 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3458 : Nonempty (sp53) := condition1598
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1601 : ¬(T2Space (sp30)) :=
  have _h3461 : Nonempty (sp53) := condition1598
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1602 : TopologyByExample.DSpace (sp30) :=
  propLogic44 _ _ fact1525 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1603 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic44 _ _ fact1526 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1604 : TopologyByExample.SoberSpace (sp30) :=
  propLogic44 _ _ fact1527 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1605 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic43 _ _ Shared00.fact1092 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1606 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic44 _ _ fact1528 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1607 : TopologyByExample.BSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1093 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1608 : TopologyByExample.CSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1094 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1609 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1099 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1610 : CompactSpace (sp30) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1611 : LocallyCompactSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1104 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1612 : PrespectralSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1098 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1613 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic44 _ _ Shared00.fact1096 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ Shared00.fact1105 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1615 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3490 : Nonempty (sp53) := condition1598
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1616 : ¬(Finite (sp30)) :=
  propLogic43 _ _ Shared00.fact1101 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1617 : Countable (sp30) :=
  propLogic44 _ _ Shared00.fact1100 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1618 : FirstCountableTopology (sp30) :=
  propLogic44 _ _ Shared00.fact1102 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1619 : SecondCountableTopology (sp30) :=
  propLogic44 _ _ Shared00.fact1106 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1620 : BaireSpace (sp30) :=
  propLogic44 _ _ fact1529 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1621 : T0Space (sp30) :=
  propLogic44 _ _ Shared00.fact1108 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1622 : TopologyByExample.TDSpace (sp60) :=
  propLogic44 _ _ Shared03.fact61 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : ¬(T1Space (sp60)) :=
  have _h3507 : Nonempty TopologyByExample.KhalimskyLine := condition268
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1624 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3510 : Nonempty TopologyByExample.KhalimskyLine := condition268
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1625 : ¬(T2Space (sp60)) :=
  have _h3513 : Nonempty TopologyByExample.KhalimskyLine := condition268
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1626 : TopologyByExample.DSpace (sp60) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1627 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic44 _ _ Shared03.fact65 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1628 : TopologyByExample.SoberSpace (sp60) :=
  propLogic44 _ _ Shared03.fact58 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1629 : AlexandrovDiscrete (sp60) :=
  propLogic44 _ _ Shared03.fact30 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1630 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic44 _ _ Shared03.fact56 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1631 : TopologyByExample.BSpace (sp60) :=
  propLogic44 _ _ Shared03.fact31 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1632 : TopologyByExample.CSpace (sp60) :=
  propLogic44 _ _ Shared03.fact35 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1633 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1634 : CompactSpace (sp60) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1635 : LocallyCompactSpace (sp60) :=
  propLogic44 _ _ Shared03.fact42 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1636 : PrespectralSpace (sp60) :=
  propLogic44 _ _ Shared03.fact40 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1637 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic44 _ _ Shared03.fact36 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1638 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ Shared03.fact52 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1639 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3542 : Nonempty TopologyByExample.KhalimskyLine := condition268
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1640 : ¬(Finite (sp60)) :=
  propLogic43 _ _ Shared03.fact46 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1641 : Countable (sp60) :=
  propLogic44 _ _ Shared03.fact44 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1642 : FirstCountableTopology (sp60) :=
  propLogic44 _ _ Shared03.fact47 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1643 : SecondCountableTopology (sp60) :=
  propLogic44 _ _ Shared03.fact57 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1644 : BaireSpace (sp60) :=
  propLogic44 _ _ Shared03.fact33 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1645 : T0Space (sp60) :=
  propLogic44 _ _ Shared03.fact60 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared02.fact417, fact2, fact3, fact4, Shared02.fact396, Shared02.fact422, Shared02.fact415, Shared02.fact374, Shared02.fact411, Shared02.fact376, Shared02.fact378, Shared02.fact386, fact5, Shared02.fact402, Shared02.fact384, Shared02.fact381, Shared02.fact404, fact6, Shared02.fact398, Shared02.fact392, Shared02.fact400, Shared02.fact413, fact7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false Shared02.fact417) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared02.fact396) (dec_false Shared02.fact422) (dec_false Shared02.fact415) (dec_false Shared02.fact374) (dec_false Shared02.fact411) (dec_false Shared02.fact376) (dec_false Shared02.fact378) (dec_false Shared02.fact386) (dec_false fact5) (dec_false Shared02.fact402) (dec_false Shared02.fact384) (dec_false Shared02.fact381) (dec_false Shared02.fact404) (dec_false fact6) (dec_false Shared02.fact398) (dec_false Shared02.fact392) (dec_false Shared02.fact400) (dec_false Shared02.fact413) (dec_false fact7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared02.fact420, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact8, fact9, fact10, fact11, fact12, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact32, realises6⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨Shared02.fact418, fact34, fact35, fact36, Shared02.fact397, Shared02.fact423, Shared02.fact416, Shared02.fact375, Shared02.fact412, Shared02.fact377, Shared02.fact379, Shared02.fact387, Shared02.fact383, Shared02.fact403, Shared02.fact385, Shared02.fact382, Shared02.fact405, fact37, Shared02.fact399, Shared02.fact393, Shared02.fact401, Shared02.fact414, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false Shared02.fact418) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true Shared02.fact397) (dec_false Shared02.fact423) (dec_false Shared02.fact416) (dec_false Shared02.fact375) (dec_false Shared02.fact412) (dec_false Shared02.fact377) (dec_false Shared02.fact379) (dec_false Shared02.fact387) (dec_true Shared02.fact383) (dec_false Shared02.fact403) (dec_false Shared02.fact385) (dec_false Shared02.fact382) (dec_false Shared02.fact405) (dec_false fact37) (dec_false Shared02.fact399) (dec_false Shared02.fact393) (dec_false Shared02.fact401) (dec_false Shared02.fact414) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared02.fact421, realises16⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact40, fact44, fact46, fact48, fact50, fact52, fact54, fact55, fact56, fact57, fact58, fact60, fact62, fact64, fact65, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact40) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact60) (dec_false fact62) (dec_true fact64) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact77, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact78, fact79, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact78) (dec_false fact79) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_true fact100) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact124, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact125, fact126, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact125) (dec_true fact126) (dec_false fact81) (dec_false fact83) (dec_true fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_true fact99) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact123, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact130, fact131, fact133, fact134, fact136, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact150, fact151, fact156, fact157, fact159, fact160, fact161, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact130) (dec_true fact131) (dec_true fact133) (dec_true fact134) (dec_true fact136) (dec_true fact138) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact150) (dec_false fact151) (dec_false fact156) (dec_false fact157) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact168, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact39, fact43, fact45, fact47, fact49, fact51, fact53, fact169, fact170, fact171, fact172, fact59, fact61, fact63, fact173, fact66, fact174, fact175, fact176, fact177, fact179, fact181, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact39) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact59) (dec_false fact61) (dec_true fact63) (dec_false fact173) (dec_false fact66) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_true fact181) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact76, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact205, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact206, fact207, fact208, fact209, fact211, fact213, fact215, fact216, fact218, fact220, fact222, fact224, fact226, fact228, fact230, fact232, fact234, fact235, fact236, fact238, fact240, fact242, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_true fact224) (dec_false fact226) (dec_true fact228) (dec_true fact230) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_true fact240) (dec_true fact242) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact246, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact247, fact248, fact249, fact250, fact210, fact212, fact214, fact251, fact217, fact219, fact221, fact223, fact225, fact227, fact229, fact231, fact233, fact252, fact253, fact237, fact239, fact241, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact251) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_true fact223) (dec_false fact225) (dec_true fact227) (dec_true fact229) (dec_false fact231) (dec_false fact233) (dec_false fact252) (dec_false fact253) (dec_false fact237) (dec_true fact239) (dec_true fact241) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact245, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact254, fact255, fact256, fact257, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact267, fact271, fact273, fact275, fact277, fact279, fact280, fact281, fact283, fact285, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact267) (dec_false fact271) (dec_true fact273) (dec_true fact275) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_true fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact290, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact314, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact328, fact330, fact336, fact337, fact340, fact344, fact345, fact347, fact350, fact352, fact355, fact359, fact362, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact328) (dec_false fact330) (dec_false fact336) (dec_false fact337) (dec_false fact340) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_true fact350) (dec_false fact352) (dec_false fact355) (dec_false fact359) (dec_false fact362) (dec_true fact365) (dec_true fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact369, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact370, fact371, fact372, fact373, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact394, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true fact415) (dec_true fact416) (dec_false fact417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact418, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact442, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact443, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact443) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact467, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact468, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact468) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_true fact493) (dec_false fact494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact495, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact496, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact496) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_true fact518) (dec_false fact519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact520, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact129, fact128, fact132, fact127, fact135, fact137, fact139, fact524, fact525, fact529, fact528, fact530, fact533, fact527, fact534, fact149, fact535, fact155, fact537, fact158, fact531, fact538, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact129) (dec_true fact128) (dec_true fact132) (dec_true fact127) (dec_true fact135) (dec_true fact137) (dec_true fact139) (dec_false fact524) (dec_false fact525) (dec_false fact529) (dec_false fact528) (dec_false fact530) (dec_false fact533) (dec_false fact527) (dec_false fact534) (dec_true fact149) (dec_false fact535) (dec_false fact155) (dec_false fact537) (dec_true fact158) (dec_true fact531) (dec_true fact538) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact167, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact539, fact540, fact541, fact542, fact544, fact546, fact548, fact549, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact568, fact569, fact571, fact573, fact575, fact577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_true fact557) (dec_false fact559) (dec_true fact561) (dec_true fact563) (dec_true fact565) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact571) (dec_true fact573) (dec_true fact575) (dec_false fact577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact579, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact580, fact581, fact582, fact583, fact543, fact545, fact547, fact584, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact585, fact586, fact570, fact572, fact574, fact576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false fact584) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556) (dec_false fact558) (dec_true fact560) (dec_true fact562) (dec_true fact564) (dec_false fact566) (dec_false fact585) (dec_false fact586) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_false fact576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact578, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606) (dec_true fact607) (dec_true fact608) (dec_false fact609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact610, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_true fact624) (dec_true fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact634, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact645, fact647, fact648, fact649, fact650, fact651, fact653, fact654, fact655, fact656, fact658, fact659, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_true fact645) (dec_true fact647) (dec_true fact648) (dec_false fact649) (dec_true fact650) (dec_true fact651) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact658) (dec_true fact659) (dec_true fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact662, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact663, Shared03.fact773, Shared03.fact765, Shared03.fact774, Shared03.fact762, Shared03.fact775, Shared03.fact771, fact664, Shared03.fact769, fact644, fact646, Shared03.fact761, Shared03.fact759, Shared03.fact766, Shared03.fact760, fact652, Shared03.fact767, Shared03.fact776, Shared03.fact763, fact657, Shared03.fact764, Shared03.fact770, Shared03.fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact663) (dec_false Shared03.fact773) (dec_false Shared03.fact765) (dec_false Shared03.fact774) (dec_false Shared03.fact762) (dec_false Shared03.fact775) (dec_false Shared03.fact771) (dec_true fact664) (dec_true Shared03.fact769) (dec_true fact644) (dec_true fact646) (dec_true Shared03.fact761) (dec_false Shared03.fact759) (dec_true Shared03.fact766) (dec_true Shared03.fact760) (dec_true fact652) (dec_false Shared03.fact767) (dec_false Shared03.fact776) (dec_false Shared03.fact763) (dec_true fact657) (dec_true Shared03.fact764) (dec_true Shared03.fact770) (dec_false Shared03.fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact772, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact665, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact665) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact689, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact690, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact690) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_true fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact714, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact715, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact715) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact739, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact740, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact740) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_false fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact764, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact788, realises501⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact789, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact789) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact814, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact815, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact815) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact840, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact841, fact842, fact843, fact844, fact845, fact847, fact846, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_true fact847) (dec_true fact846) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact864, realises531⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact865, fact866, fact867, fact868, fact869, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_true fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_false fact880) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact890, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact214, Shared02.fact213, Shared02.fact199, fact891, Shared02.fact225, fact870, Shared02.fact239, Shared02.fact195, Shared02.fact236, Shared02.fact207, Shared02.fact215, Shared02.fact220, Shared02.fact216, Shared02.fact219, Shared02.fact206, fact881, Shared02.fact235, Shared02.fact205, Shared02.fact229, Shared02.fact224, Shared02.fact233, Shared02.fact238, Shared02.fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact214) (dec_true Shared02.fact213) (dec_true Shared02.fact199) (dec_true fact891) (dec_true Shared02.fact225) (dec_true fact870) (dec_true Shared02.fact239) (dec_false Shared02.fact195) (dec_false Shared02.fact236) (dec_false Shared02.fact207) (dec_false Shared02.fact215) (dec_true Shared02.fact220) (dec_true Shared02.fact216) (dec_true Shared02.fact219) (dec_false Shared02.fact206) (dec_true fact881) (dec_false Shared02.fact235) (dec_false Shared02.fact205) (dec_false Shared02.fact229) (dec_false Shared02.fact224) (dec_false Shared02.fact233) (dec_false Shared02.fact238) (dec_true Shared02.fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact241, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_true fact913) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact916, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact941, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact942, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact942) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_true fact966) (dec_true fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact968, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact969, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact969) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact994, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact995, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact995) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1019, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1020, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1020) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1044, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1045, fact1046, fact1047, fact1048, fact1049, fact1051, fact1050, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_true fact1051) (dec_true fact1050) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1068, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1092, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.fact212, Shared00.fact211, Shared00.fact227, Shared00.fact231, Shared00.fact224, fact13, Shared00.fact229, Shared00.fact208, Shared00.fact228, Shared00.fact207, Shared00.fact213, Shared00.fact221, Shared00.fact217, Shared00.fact220, Shared00.fact206, Shared00.fact214, Shared00.fact225, Shared00.fact232, Shared00.fact226, Shared00.fact223, fact178, fact180, Shared00.fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared00.fact212) (dec_true Shared00.fact211) (dec_false Shared00.fact227) (dec_false Shared00.fact231) (dec_true Shared00.fact224) (dec_true fact13) (dec_true Shared00.fact229) (dec_false Shared00.fact208) (dec_false Shared00.fact228) (dec_false Shared00.fact207) (dec_false Shared00.fact213) (dec_true Shared00.fact221) (dec_false Shared00.fact217) (dec_true Shared00.fact220) (dec_false Shared00.fact206) (dec_false Shared00.fact214) (dec_false Shared00.fact225) (dec_false Shared00.fact232) (dec_false Shared00.fact226) (dec_false Shared00.fact223) (dec_true fact178) (dec_true fact180) (dec_true Shared00.fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared00.fact230, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1093) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_true fact1107) (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1117, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1118, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1118) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1142, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1143, fact1144, fact1145, fact1146, fact1147, fact1150, fact1151, fact1152, fact1154, fact1156, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_true fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1154) (dec_false fact1156) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_true fact1171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1172, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1173, fact1174, fact1175, fact1176, fact258, fact1149, fact1148, fact1177, fact1153, fact1155, fact1157, fact266, fact270, fact272, fact274, fact276, fact278, fact1178, fact1179, fact282, fact284, fact286, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact258) (dec_true fact1149) (dec_true fact1148) (dec_false fact1177) (dec_false fact1153) (dec_false fact1155) (dec_false fact1157) (dec_true fact266) (dec_false fact270) (dec_true fact272) (dec_true fact274) (dec_false fact276) (dec_false fact278) (dec_false fact1178) (dec_false fact1179) (dec_false fact282) (dec_true fact284) (dec_true fact286) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact289, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1203, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1227, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1251, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1275, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact317, fact316, fact348, fact315, fact374, fact922, fact338, fact327, fact329, fact335, fact334, fact339, fact343, fact333, fact346, fact349, fact351, fact354, fact358, fact361, fact364, fact363, fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact317) (dec_true fact316) (dec_true fact348) (dec_true fact315) (dec_true fact374) (dec_true fact922) (dec_true fact338) (dec_false fact327) (dec_false fact329) (dec_false fact335) (dec_false fact334) (dec_false fact339) (dec_false fact343) (dec_false fact333) (dec_false fact346) (dec_true fact349) (dec_false fact351) (dec_false fact354) (dec_false fact358) (dec_false fact361) (dec_true fact364) (dec_true fact363) (dec_true fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact368, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1276, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1276) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1300, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1301, fact1302, fact1304, fact1308, fact1309, fact1303, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1301) (dec_false fact1302) (dec_false fact1304) (dec_false fact1308) (dec_true fact1309) (dec_false fact1303) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_true fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1329, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1330, fact1342, fact1344, fact1347, fact1348, fact1343, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1330) (dec_false fact1342) (dec_false fact1344) (dec_false fact1347) (dec_true fact1348) (dec_false fact1343) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1367, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1368, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1368) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1392, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1393, fact1398, fact1406, fact1404, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1421, fact1422, fact1423, fact1399, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1393) (dec_false fact1398) (dec_false fact1406) (dec_false fact1404) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1399) (dec_true fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1426, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1427, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1427) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1451, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1452, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1452) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1476, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1500, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1524, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact1107, Shared00.fact1109, Shared00.fact1103, Shared00.fact1110, fact1525, fact1526, fact1527, Shared00.fact1092, fact1528, Shared00.fact1093, Shared00.fact1094, Shared00.fact1099, Shared00.fact1097, Shared00.fact1104, Shared00.fact1098, Shared00.fact1096, Shared00.fact1105, Shared00.fact1111, Shared00.fact1101, Shared00.fact1100, Shared00.fact1102, Shared00.fact1106, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact1107) (dec_false Shared00.fact1109) (dec_false Shared00.fact1103) (dec_false Shared00.fact1110) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527) (dec_false Shared00.fact1092) (dec_true fact1528) (dec_true Shared00.fact1093) (dec_true Shared00.fact1094) (dec_true Shared00.fact1099) (dec_false Shared00.fact1097) (dec_true Shared00.fact1104) (dec_true Shared00.fact1098) (dec_true Shared00.fact1096) (dec_false Shared00.fact1105) (dec_false Shared00.fact1111) (dec_false Shared00.fact1101) (dec_true Shared00.fact1100) (dec_true Shared00.fact1102) (dec_true Shared00.fact1106) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact1108, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact61, Shared03.fact63, Shared03.fact51, Shared03.fact64, Shared03.fact45, Shared03.fact65, Shared03.fact58, Shared03.fact30, Shared03.fact56, Shared03.fact31, Shared03.fact35, Shared03.fact43, Shared03.fact39, Shared03.fact42, Shared03.fact40, Shared03.fact36, Shared03.fact52, Shared03.fact50, Shared03.fact46, Shared03.fact44, Shared03.fact47, Shared03.fact57, Shared03.fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact61) (dec_false Shared03.fact63) (dec_false Shared03.fact51) (dec_false Shared03.fact64) (dec_true Shared03.fact45) (dec_true Shared03.fact65) (dec_true Shared03.fact58) (dec_true Shared03.fact30) (dec_true Shared03.fact56) (dec_true Shared03.fact31) (dec_true Shared03.fact35) (dec_true Shared03.fact43) (dec_false Shared03.fact39) (dec_true Shared03.fact42) (dec_true Shared03.fact40) (dec_true Shared03.fact36) (dec_false Shared03.fact52) (dec_false Shared03.fact50) (dec_false Shared03.fact46) (dec_true Shared03.fact44) (dec_true Shared03.fact47) (dec_true Shared03.fact57) (dec_true Shared03.fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact60, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1530, fact1531, fact1533, fact1537, fact1538, fact1532, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1530) (dec_false fact1531) (dec_false fact1533) (dec_false fact1537) (dec_true fact1538) (dec_false fact1532) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1558, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1559, fact1571, fact1573, fact1576, fact1577, fact1572, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1559) (dec_false fact1571) (dec_false fact1573) (dec_false fact1576) (dec_true fact1577) (dec_false fact1572) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1596, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1597, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1597) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1621, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1645, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
