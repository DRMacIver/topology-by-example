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
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp31 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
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
  propLogic58 _ _ _ Shared02.fact114 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic57 _ _ _ Shared02.fact108 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(T2Space (sp56)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic58 _ _ _ Shared02.fact115 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic58 _ _ _ Shared02.fact117 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : ¬(BaireSpace (sp56)) :=
  have _h20 : Nonempty TopologyByExample.Telophase := condition0
  have _h21 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic55 _ _ _ _ _ _ _ Shared02.fact99 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : TopologyByExample.TDSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact142 Shared03.fact372 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(T1Space (sp11)) :=
  propLogic50 _ _ _ Shared03.fact349 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact157 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(T2Space (sp11)) :=
  propLogic46 _ _ _ Shared00.fact161 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : TopologyByExample.DSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact154 Shared03.fact340 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic4 _ _ Shared00.fact159 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact13 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic66 _ _ _ fact12 Shared03.fact376 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic50 _ _ _ Shared03.fact371 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic46 _ _ _ Shared00.fact138 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact158 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact137 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact143 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic50 _ _ _ Shared03.fact337 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(CompactSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact147 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic50 _ _ _ Shared03.fact352 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(PrespectralSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact136 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact144 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact155 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic46 _ _ _ Shared00.fact162 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact26 : ¬(Finite (sp11)) :=
  propLogic46 _ _ _ Shared00.fact156 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(Countable (sp11)) :=
  propLogic46 _ _ _ Shared00.fact153 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(FirstCountableTopology (sp11)) :=
  propLogic50 _ _ _ Shared03.fact346 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(SecondCountableTopology (sp11)) :=
  propLogic50 _ _ _ Shared03.fact369 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : ¬(BaireSpace (sp11)) :=
  propLogic50 _ _ _ Shared03.fact321 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : T0Space (sp11) :=
  propLogic66 _ _ _ Shared00.fact160 Shared03.fact374 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp56) := by
  have h75 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h75
  have h76 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h76
  have h74 : Nonempty (sp56) := inferInstance
  exact h74
private theorem fact33 : ¬(T1Space (sp32)) :=
  have _h77 : Nonempty (sp56) := condition32
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact34 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h80 : Nonempty (sp56) := condition32
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact35 : ¬(T2Space (sp32)) :=
  have _h83 : Nonempty (sp56) := condition32
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact36 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h86 : Nonempty (sp56) := condition32
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact37 : ¬(BaireSpace (sp32)) :=
  propLogic40 _ _ fact6 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact38 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h95 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h94 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact38 h95
    exact h94
private theorem fact40 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : T1Space (sp65) :=
  propLogic34 _ _ fact40 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : TopologyByExample.TDSpace (sp65) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact43 : TopologyByExample.TDSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact142 Shared03.fact644 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact44 : TopologyByExample.TDSpace (sp23) :=
  propLogic68 _ _ _ fact42 fact43 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (sp66) := by
  have h105 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h105
  have h106 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h105
    exact (inferInstance))
  let : Nonempty Bool := h106
  have h104 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h105
    let h_nonempty := h106
    exact (inferInstance))
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty TopologyByExample.NatUpperSpace := by
  have h108 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h108
private theorem fact47 : ¬(T1Space (sp50)) :=
  have _h107 : Nonempty (sp66) := condition45
  have _h109 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic50 _ _ _ Shared03.fact982 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact48 : ¬(T1Space (sp23)) :=
  propLogic58 _ _ _ fact47 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h114 : Nonempty (sp66) := condition45
  have _h115 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic58 _ _ _ fact49 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact51 : ¬(T2Space (sp50)) :=
  have _h120 : Nonempty (sp66) := condition45
  have _h121 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact161 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact52 : ¬(T2Space (sp23)) :=
  propLogic58 _ _ _ fact51 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact53 : ¬(TopologyByExample.DSpace (sp50)) :=
  have _h126 : Nonempty (sp66) := condition45
  have _h127 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic50 _ _ _ Shared03.fact630 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact54 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic58 _ _ _ fact53 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact55 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h132 : Nonempty (sp66) := condition45
  have _h133 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic54 _ _ _ _ _ Shared03.fact976 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic58 _ _ _ fact55 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h138 : Nonempty (sp66) := condition45
  have _h139 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic50 _ _ _ Shared03.fact977 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic58 _ _ _ fact57 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact59 : ¬(LocallyPathConnectedSpace (sp65)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact60 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp65)))
private theorem fact61 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic60 _ _ _ fact60 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic10 _ _ _ fact42 fact60 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact63 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic60 _ _ _ fact62 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact64 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact65 : TopologyByExample.KCSpace (sp65) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ fact39 fact64 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact67 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact69 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact70 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact67 fact69 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic37 _ _ fact70 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(PrespectralSpace (sp65)) :=
  propLogic2 _ _ _ fact65 fact71 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp65)))
private theorem fact73 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp65)))
private theorem fact74 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic60 _ _ _ fact73 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact75 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic10 _ _ _ fact42 fact60 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp65)))
private theorem fact76 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic60 _ _ _ fact75 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact77 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact78 : RegularSpace (sp65) :=
  propLogic97 _ _ _ _ fact39 fact77 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : CompactSpace (sp65) :=
  propLogic30 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact80 : WeaklyLocallyCompactSpace (sp65) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp65)))
private theorem fact81 : LocallyCompactSpace (sp65) :=
  propLogic14 _ _ _ fact78 fact80 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp65)))
private theorem fact82 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact83 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact151 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic68 _ _ _ fact82 fact83 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact85 : ¬(CompactSpace (sp50)) :=
  have _h186 : Nonempty (sp66) := condition45
  have _h187 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact147 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact86 : ¬(CompactSpace (sp23)) :=
  propLogic58 _ _ _ fact85 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact87 : LocallyCompactSpace (sp50) :=
  propLogic14 _ _ _ Shared00.fact150 Shared03.fact625 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact88 : LocallyCompactSpace (sp23) :=
  propLogic68 _ _ _ fact81 fact87 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact89 : ¬(PrespectralSpace (sp23)) :=
  propLogic60 _ _ _ fact72 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact90 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h198 : Nonempty (sp66) := condition45
  have _h199 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic62 _ _ _ _ _ Shared00.fact144 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic58 _ _ _ fact90 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact92 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact93 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact94 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact95 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic37 _ _ fact94 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic60 _ _ _ fact95 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic60 _ _ _ fact71 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact98 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(Finite (sp65)) :=
  propLogic35 _ _ fact98 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(Finite (sp23)) :=
  propLogic60 _ _ _ fact99 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact101 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact102 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact103 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : ¬(Countable (sp65)) :=
  propLogic35 _ _ fact103 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : ¬(Countable (sp23)) :=
  propLogic60 _ _ _ fact104 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact106 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact107 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact108 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic67 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact109 : ¬(FirstCountableTopology (sp65)) :=
  propLogic115 _ _ _ fact40 fact108 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact110 : ¬(FirstCountableTopology (sp23)) :=
  propLogic60 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact111 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact112 : ¬(SecondCountableTopology (sp65)) :=
  propLogic37 _ _ fact111 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact113 : ¬(SecondCountableTopology (sp23)) :=
  propLogic60 _ _ _ fact112 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact114 : ¬(BaireSpace (sp50)) :=
  have _h240 : Nonempty (sp66) := condition45
  have _h241 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic65 _ _ _ _ _ _ _ Shared03.fact950 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact115 : ¬(BaireSpace (sp23)) :=
  propLogic58 _ _ _ fact114 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact116 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact117 : T0Space (sp65) :=
  propLogic34 _ _ fact116 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact118 : T0Space (sp50) :=
  propLogic14 _ _ _ Shared00.fact160 Shared03.fact643 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact119 : T0Space (sp23) :=
  propLogic68 _ _ _ fact117 fact118 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact120 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic91 _ _ _ Shared03.fact734 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact121 : ¬(T1Space (sp19)) :=
  propLogic91 _ _ _ Shared03.fact738 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h259
private theorem fact123 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h258 : Nonempty (sp66) := condition45
  have _h260 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic57 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic90 _ _ _ fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact125 : ¬(T2Space (sp42)) :=
  have _h265 : Nonempty (sp66) := condition45
  have _h266 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared02.fact424 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(T2Space (sp19)) :=
  propLogic90 _ _ _ fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact127 : TopologyByExample.DSpace (sp42) :=
  propLogic15 _ _ _ Shared00.fact154 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : TopologyByExample.DSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact720 fact127 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact129 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  have _h275 : Nonempty (sp66) := condition45
  have _h276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic61 _ _ _ _ _ Shared02.fact407 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic90 _ _ _ fact129 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  have _h281 : Nonempty (sp66) := condition45
  have _h282 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared02.fact411 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic90 _ _ _ fact131 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h287 : Nonempty (sp66) := condition45
  have _h288 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared03.fact379 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic90 _ _ _ fact133 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact135 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h293 : Nonempty (sp66) := condition45
  have _h294 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic61 _ _ _ _ _ Shared01.fact18 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic90 _ _ _ fact135 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h299 : Nonempty (sp66) := condition45
  have _h300 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared03.fact384 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic90 _ _ _ fact137 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact139 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h305 : Nonempty (sp66) := condition45
  have _h306 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared03.fact383 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic90 _ _ _ fact139 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact141 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic15 _ _ _ Shared00.fact151 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact713 fact141 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact143 : ¬(CompactSpace (sp42)) :=
  have _h315 : Nonempty (sp66) := condition45
  have _h316 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic60 _ _ _ Shared00.fact147 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(CompactSpace (sp19)) :=
  propLogic90 _ _ _ fact143 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact145 : LocallyCompactSpace (sp42) :=
  propLogic15 _ _ _ Shared00.fact150 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : LocallyCompactSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact698 fact145 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact147 : ¬(PrespectralSpace (sp42)) :=
  have _h325 : Nonempty (sp66) := condition45
  have _h326 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic60 _ _ _ Shared00.fact136 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(PrespectralSpace (sp19)) :=
  propLogic90 _ _ _ fact147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact149 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h331 : Nonempty (sp66) := condition45
  have _h332 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic56 _ _ _ _ _ Shared00.fact144 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic90 _ _ _ fact149 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h337 : Nonempty (sp66) := condition45
  have _h338 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic60 _ _ _ Shared00.fact155 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic90 _ _ _ fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h343 : Nonempty (sp66) := condition45
  have _h344 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared02.fact428 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic90 _ _ _ fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact155 : ¬(Finite (sp42)) :=
  have _h349 : Nonempty (sp66) := condition45
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic58 _ _ _ Shared01.fact14 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(Finite (sp19)) :=
  propLogic90 _ _ _ fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact157 : ¬(Countable (sp42)) :=
  have _h355 : Nonempty (sp66) := condition45
  have _h356 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic60 _ _ _ Shared00.fact153 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : ¬(Countable (sp19)) :=
  propLogic90 _ _ _ fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact159 : ¬(FirstCountableTopology (sp42)) :=
  have _h361 : Nonempty (sp66) := condition45
  propLogic37 _ _ Shared03.fact378 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(FirstCountableTopology (sp19)) :=
  propLogic90 _ _ _ fact159 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact161 : ¬(SecondCountableTopology (sp42)) :=
  have _h366 : Nonempty (sp66) := condition45
  propLogic37 _ _ Shared03.fact411 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : ¬(SecondCountableTopology (sp19)) :=
  propLogic90 _ _ _ fact161 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact163 : ¬(BaireSpace (sp42)) :=
  have _h371 : Nonempty (sp66) := condition45
  have _h372 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition122
  propLogic55 _ _ _ _ _ _ _ Shared03.fact386 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(BaireSpace (sp19)) :=
  propLogic90 _ _ _ fact163 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact165 : T0Space (sp42) :=
  propLogic15 _ _ _ Shared00.fact160 Shared03.fact416 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : T0Space (sp19) :=
  propLogic89 _ _ _ Shared03.fact719 fact165 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact167 : TopologyByExample.TDSpace (sp42) :=
  propLogic15 _ _ _ Shared00.fact142 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : T1Space (sp42) :=
  propLogic15 _ _ _ Shared00.fact141 Shared03.fact415 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact170 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact171 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact172 : TopologyByExample.TDSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact27 fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : T1Space (sp61) :=
  propLogic66 _ _ _ Shared00.fact23 fact170 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact175 : TopologyByExample.KCSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact13 fact174 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : T2Space (sp61) :=
  propLogic66 _ _ _ Shared00.fact12 fact169 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.DSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact24 fact177 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact180 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact29 fact179 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact182 : TopologyByExample.SoberSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact21 fact181 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic46 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact188 : ¬(CompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(PrespectralSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact174 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact192 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic66 _ _ _ Shared00.fact14 fact191 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact193 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic46 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact194 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact195 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact196 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic50 _ _ _ fact197 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact199 : ¬(Finite (sp61)) :=
  propLogic46 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact200 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact201 : Countable (sp61) :=
  propLogic66 _ _ _ Shared00.fact3 fact200 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact202 : ¬(FirstCountableTopology (sp61)) :=
  propLogic46 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact203 : ¬(SecondCountableTopology (sp61)) :=
  propLogic46 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact204 : TopologyByExample.LocallyCountableSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.KirchSpace := by
  have h451 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h451
private theorem fact207 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h452 : Nonempty TopologyByExample.KirchSpace := condition206
  propLogic27 _ _ _ _ fact170 fact204 fact205 (fun _ _ _ ↦ «conditional_rule.baire-locally-countable-t1-implies-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact208 : ¬(BaireSpace (sp61)) :=
  propLogic50 _ _ _ fact207 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact209 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact210 : T0Space (sp61) :=
  propLogic66 _ _ _ Shared00.fact10 fact209 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact211 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h460 : Nonempty (sp66) := condition45
  have _h461 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact138 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact212 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h464 : Nonempty (sp66) := condition45
  have _h465 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic49 _ _ _ _ _ Shared00.fact158 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h468 : Nonempty (sp66) := condition45
  have _h469 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact137 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h472 : Nonempty (sp66) := condition45
  have _h473 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact143 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact215 : ¬(PrespectralSpace (sp50)) :=
  have _h476 : Nonempty (sp66) := condition45
  have _h477 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact136 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact216 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h480 : Nonempty (sp66) := condition45
  have _h481 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact155 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h484 : Nonempty (sp66) := condition45
  have _h485 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact162 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact218 : ¬(Finite (sp50)) :=
  have _h488 : Nonempty (sp66) := condition45
  have _h489 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact156 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact219 : ¬(Countable (sp50)) :=
  have _h492 : Nonempty (sp66) := condition45
  have _h493 : Nonempty TopologyByExample.NatUpperSpace := condition46
  propLogic46 _ _ _ Shared00.fact153 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact220 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact221 : FirstCountableTopology (sp50) :=
  propLogic14 _ _ _ fact220 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact222 : SecondCountableTopology (sp66) :=
  have h500 : Finite Bool := inferInstance
  let : Finite Bool := h500
  have h501 : Countable Bool := (by
    let I := Bool
    let h_finite := h500
    exact (inferInstance))
  let : Countable Bool := h501
  (by
    let I := Bool
    let h_finite := h500
    let h_countable := h501
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact223 : SecondCountableTopology (sp50) :=
  propLogic14 _ _ _ fact222 Shared03.fact640 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact224 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : ¬(T1Space (sp31)) :=
  propLogic90 _ _ _ Shared02.fact543 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact157 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(T2Space (sp31)) :=
  propLogic91 _ _ _ Shared00.fact161 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : TopologyByExample.DSpace (sp31) :=
  propLogic89 _ _ _ Shared00.fact154 Shared02.fact531 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic91 _ _ _ Shared00.fact138 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact158 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact137 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact143 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic89 _ _ _ Shared00.fact151 Shared02.fact529 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(CompactSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact147 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : LocallyCompactSpace (sp31) :=
  propLogic89 _ _ _ Shared00.fact150 Shared02.fact536 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(PrespectralSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact136 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact144 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact155 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact162 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(Finite (sp31)) :=
  propLogic91 _ _ _ Shared00.fact156 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Countable (sp31)) :=
  propLogic91 _ _ _ Shared00.fact153 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : FirstCountableTopology (sp31) :=
  propLogic89 _ _ _ fact220 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : SecondCountableTopology (sp31) :=
  propLogic89 _ _ _ fact222 Shared02.fact538 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(BaireSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : T0Space (sp31) :=
  propLogic89 _ _ _ Shared00.fact160 Shared02.fact541 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic91 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact249 : ¬(T1Space (sp6)) :=
  propLogic91 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact250 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic91 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact251 : ¬(T2Space (sp6)) :=
  propLogic91 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact252 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic90 _ _ _ fact252 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact254 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic90 _ _ _ fact254 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic90 _ _ _ fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact258 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic91 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic90 _ _ _ fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact467 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic90 _ _ _ fact261 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact469 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic90 _ _ _ fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic89 _ _ _ Shared03.fact1057 Shared02.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic89 _ _ _ Shared03.fact404 fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact267 : ¬(CompactSpace (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1050 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : ¬(CompactSpace (sp6)) :=
  propLogic90 _ _ _ fact267 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact269 : LocallyCompactSpace (sp26) :=
  propLogic89 _ _ _ Shared03.fact1056 Shared02.fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : LocallyCompactSpace (sp6) :=
  propLogic89 _ _ _ Shared03.fact403 fact269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact271 : PrespectralSpace (sp26) :=
  propLogic89 _ _ _ Shared03.fact1054 Shared02.fact472 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : PrespectralSpace (sp6) :=
  propLogic89 _ _ _ Shared03.fact398 fact271 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact273 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic90 _ _ _ fact273 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact275 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic90 _ _ _ fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact278 : ¬(Finite (sp6)) :=
  propLogic91 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact279 : ¬(Countable (sp26)) :=
  propLogic90 _ _ _ Shared02.fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(Countable (sp6)) :=
  propLogic90 _ _ _ fact279 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact281 : FirstCountableTopology (sp26) :=
  propLogic89 _ _ _ Shared03.fact1062 Shared02.fact479 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : FirstCountableTopology (sp6) :=
  propLogic89 _ _ _ Shared03.fact921 fact281 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact283 : SecondCountableTopology (sp26) :=
  propLogic89 _ _ _ Shared03.fact1079 Shared02.fact486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : SecondCountableTopology (sp6) :=
  propLogic89 _ _ _ Shared03.fact920 fact283 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact285 : ¬(BaireSpace (sp26)) :=
  propLogic90 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(BaireSpace (sp6)) :=
  propLogic90 _ _ _ fact285 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact287 : T0Space (sp26) :=
  propLogic89 _ _ _ Shared03.fact1083 Shared02.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : T0Space (sp6) :=
  propLogic89 _ _ _ Shared03.fact417 fact287 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact289 : TopologyByExample.TDSpace (sp26) :=
  propLogic89 _ _ _ Shared03.fact1113 Shared02.fact488 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(T1Space (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(T2Space (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic90 _ _ _ Shared02.fact466 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1067 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(Finite (sp26)) :=
  propLogic91 _ _ _ Shared03.fact1060 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact297 : ¬(T1Space (sp9)) :=
  propLogic46 _ _ _ Shared02.fact543 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact535 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact299 : ¬(T2Space (sp9)) :=
  propLogic46 _ _ _ Shared02.fact545 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact300 : TopologyByExample.DSpace (sp49) :=
  propLogic15 _ _ _ Shared03.fact1074 Shared03.fact768 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact301 : TopologyByExample.DSpace (sp9) :=
  propLogic66 _ _ _ Shared02.fact531 fact300 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact303 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact304 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic46 _ _ _ Shared02.fact520 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact305 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact537 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact306 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact307 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic15 _ _ _ Shared03.fact1057 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic66 _ _ _ Shared02.fact529 fact308 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty TopologyByExample.KhalimskyLine := by
  have h677 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h679
private theorem fact312 : ¬(CompactSpace (sp49)) :=
  have _h678 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h680 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic60 _ _ _ Shared03.fact1050 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact313 : ¬(CompactSpace (sp9)) :=
  propLogic50 _ _ _ fact312 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact314 : LocallyCompactSpace (sp49) :=
  propLogic15 _ _ _ Shared03.fact1056 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact315 : LocallyCompactSpace (sp9) :=
  propLogic66 _ _ _ Shared02.fact536 fact314 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact316 : PrespectralSpace (sp49) :=
  propLogic15 _ _ _ Shared03.fact1054 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact317 : PrespectralSpace (sp9) :=
  propLogic66 _ _ _ Shared02.fact528 fact316 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact318 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h693 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h694 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic80 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact319 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic50 _ _ _ fact318 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h699 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h700 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic50 _ _ _ fact320 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact549 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact323 : ¬(Finite (sp9)) :=
  propLogic46 _ _ _ Shared02.fact532 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact324 : ¬(Countable (sp49)) :=
  have _h709 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h710 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact449 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact325 : ¬(Countable (sp9)) :=
  propLogic50 _ _ _ fact324 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact326 : FirstCountableTopology (sp49) :=
  propLogic15 _ _ _ Shared03.fact1062 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact327 : FirstCountableTopology (sp9) :=
  propLogic66 _ _ _ Shared02.fact533 fact326 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact328 : SecondCountableTopology (sp49) :=
  propLogic15 _ _ _ Shared03.fact1079 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact329 : SecondCountableTopology (sp9) :=
  propLogic66 _ _ _ Shared02.fact538 fact328 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact330 : ¬(BaireSpace (sp9)) :=
  propLogic46 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact331 : T0Space (sp49) :=
  propLogic15 _ _ _ Shared03.fact1083 Shared03.fact476 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : T0Space (sp9) :=
  propLogic66 _ _ _ Shared02.fact541 fact331 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact333 : TopologyByExample.TDSpace (sp35) :=
  propLogic89 _ _ _ Shared03.fact1113 Shared01.fact338 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(T1Space (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(T2Space (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : TopologyByExample.DSpace (sp35) :=
  propLogic89 _ _ _ Shared03.fact1074 Shared01.fact322 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact344 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact336 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic90 _ _ _ Shared01.fact310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact312 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact316 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic89 _ _ _ Shared03.fact1057 Shared00.fact436 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : ¬(CompactSpace (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1050 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : LocallyCompactSpace (sp35) :=
  propLogic89 _ _ _ Shared03.fact1056 Shared00.fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : PrespectralSpace (sp35) :=
  propLogic89 _ _ _ Shared03.fact1054 Shared00.fact431 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact318 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact350 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1067 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact351 : ¬(Finite (sp35)) :=
  propLogic91 _ _ _ Shared03.fact1060 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : ¬(Countable (sp35)) :=
  propLogic90 _ _ _ Shared01.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : FirstCountableTopology (sp35) :=
  propLogic89 _ _ _ Shared03.fact1062 Shared01.fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact354 : SecondCountableTopology (sp35) :=
  propLogic89 _ _ _ Shared03.fact1079 Shared01.fact334 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact355 : ¬(BaireSpace (sp35)) :=
  propLogic90 _ _ _ Shared01.fact314 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact356 : T0Space (sp35) :=
  propLogic89 _ _ _ Shared03.fact1083 Shared01.fact340 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact357 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact358 : T1Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact359 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact360 : TopologyByExample.TDSpace (sp59) :=
  propLogic66 _ _ _ fact359 Shared03.fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : ¬(T1Space (sp59)) :=
  propLogic50 _ _ _ Shared03.fact982 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact970 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(T2Space (sp59)) :=
  propLogic50 _ _ _ Shared03.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact976 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact977 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact368 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact369 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic46 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact359 fact369 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic46 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact374 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic47 _ _ _ fact357 fact373 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact375 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact376 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact377 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact378 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic46 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic46 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact381 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact380 fact375 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact382 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic46 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact384 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact385 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact386 : ¬(CompactSpace (sp59)) :=
  propLogic46 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic46 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact389 : ¬(PrespectralSpace (sp59)) :=
  propLogic46 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact391 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact392 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic66 _ _ _ fact391 Shared03.fact1170 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic46 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact396 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic46 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact398 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h852 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h851 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic67 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact398 fact367 h852
  exact h851
private theorem fact400 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic17 _ _ _ fact358 fact399 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact401 : ¬(Finite (sp59)) :=
  propLogic46 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact402 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact403 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic22 _ _ _ fact358 fact402 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact404 : ¬(Countable (sp59)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact406 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact407 : FirstCountableTopology (sp59) :=
  propLogic66 _ _ _ fact406 Shared03.fact634 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact408 : SecondCountableTopology (sp59) :=
  propLogic66 _ _ _ fact405 Shared03.fact640 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact409 : ¬(BaireSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact410 : T0Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact411 : T0Space (sp59) :=
  propLogic66 _ _ _ fact410 Shared03.fact643 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic90 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(T1Space (sp40)) :=
  propLogic90 _ _ _ Shared02.fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic90 _ _ _ Shared02.fact535 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(T2Space (sp40)) :=
  propLogic90 _ _ _ Shared02.fact545 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact417 : TopologyByExample.DSpace (sp40) :=
  propLogic89 _ _ _ fact416 Shared02.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic90 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic90 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic91 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic91 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic91 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic91 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic91 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(CompactSpace (sp40)) :=
  propLogic91 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic91 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(PrespectralSpace (sp40)) :=
  propLogic91 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic89 _ _ _ fact391 Shared02.fact525 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic91 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic91 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(Finite (sp40)) :=
  propLogic91 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(Countable (sp40)) :=
  propLogic91 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : FirstCountableTopology (sp40) :=
  propLogic89 _ _ _ fact406 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : SecondCountableTopology (sp40) :=
  propLogic89 _ _ _ fact405 Shared02.fact538 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(BaireSpace (sp40)) :=
  propLogic90 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : T0Space (sp40) :=
  propLogic89 _ _ _ fact410 Shared02.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : TopologyByExample.TDSpace (sp46) :=
  propLogic66 _ _ _ fact359 Shared02.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact438 : ¬(T1Space (sp46)) :=
  propLogic50 _ _ _ Shared02.fact258 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic50 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact440 : ¬(T2Space (sp46)) :=
  propLogic50 _ _ _ Shared02.fact259 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact441 : TopologyByExample.DSpace (sp46) :=
  propLogic66 _ _ _ fact416 Shared02.fact240 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic50 _ _ _ Shared02.fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic50 _ _ _ Shared02.fact254 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact444 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic46 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic46 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic46 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic46 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact448 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic46 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact449 : ¬(CompactSpace (sp46)) :=
  propLogic46 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact450 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic46 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact451 : ¬(PrespectralSpace (sp46)) :=
  propLogic46 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact452 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic66 _ _ _ fact391 Shared02.fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic46 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic46 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact455 : ¬(Finite (sp46)) :=
  propLogic46 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact456 : ¬(Countable (sp46)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact457 : FirstCountableTopology (sp46) :=
  propLogic66 _ _ _ fact406 Shared02.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact458 : SecondCountableTopology (sp46) :=
  propLogic66 _ _ _ fact405 Shared02.fact253 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact459 : ¬(BaireSpace (sp46)) :=
  propLogic50 _ _ _ Shared02.fact229 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact460 : T0Space (sp46) :=
  propLogic66 _ _ _ fact410 Shared02.fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact461 : TopologyByExample.TDSpace (sp64) :=
  propLogic68 _ _ _ fact359 Shared03.fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact462 : T1Space (sp64) :=
  propLogic68 _ _ _ fact358 Shared03.fact599 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact665 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact464 : ¬(T2Space (sp64)) :=
  propLogic58 _ _ _ Shared03.fact677 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact465 : TopologyByExample.DSpace (sp64) :=
  propLogic68 _ _ _ fact416 Shared03.fact600 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact467 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact468 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic58 _ _ _ Shared03.fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact469 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact472 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic60 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact473 : ¬(CompactSpace (sp64)) :=
  propLogic60 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact474 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic60 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact475 : ¬(PrespectralSpace (sp64)) :=
  propLogic60 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact476 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic68 _ _ _ fact391 Shared02.fact232 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact477 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic60 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact681 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact479 : ¬(Finite (sp64)) :=
  propLogic58 _ _ _ Shared03.fact662 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact480 : ¬(Countable (sp64)) :=
  propLogic60 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact481 : FirstCountableTopology (sp64) :=
  propLogic68 _ _ _ fact406 Shared03.fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact482 : SecondCountableTopology (sp64) :=
  propLogic68 _ _ _ fact405 Shared03.fact632 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact483 : ¬(BaireSpace (sp64)) :=
  propLogic58 _ _ _ Shared03.fact609 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact484 : T0Space (sp64) :=
  propLogic68 _ _ _ fact410 Shared03.fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact485 : TopologyByExample.TDSpace (sp37) :=
  propLogic12 _ _ fact360 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty (sp59) := by
  have h1021 : Nonempty TopologyByExample.NatUpperSpace := condition46
  let : Nonempty TopologyByExample.NatUpperSpace := h1021
  have h1020 : Nonempty (sp59) := inferInstance
  exact h1020
private theorem fact487 : ¬(T1Space (sp37)) :=
  have _h1022 : Nonempty (sp59) := condition486
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1025 : Nonempty (sp59) := condition486
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact489 : ¬(T2Space (sp37)) :=
  have _h1028 : Nonempty (sp59) := condition486
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact490 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic40 _ _ fact364 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic40 _ _ fact365 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic40 _ _ fact366 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic40 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic40 _ _ fact372 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic40 _ _ fact378 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic40 _ _ fact379 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic40 _ _ fact382 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact498 : CompactSpace (sp37) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact499 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic40 _ _ fact387 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact500 : ¬(PrespectralSpace (sp37)) :=
  propLogic40 _ _ fact389 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic12 _ _ fact392 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic40 _ _ fact394 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1057 : Nonempty (sp59) := condition486
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact504 : ¬(Finite (sp37)) :=
  propLogic40 _ _ fact401 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact505 : ¬(Countable (sp37)) :=
  propLogic40 _ _ fact404 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact506 : FirstCountableTopology (sp37) :=
  propLogic12 _ _ fact407 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact507 : SecondCountableTopology (sp37) :=
  propLogic12 _ _ fact408 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact508 : ¬(BaireSpace (sp37)) :=
  propLogic40 _ _ fact409 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact509 : T0Space (sp37) :=
  propLogic12 _ _ fact411 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact510 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic40 _ _ fact412 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty (CofiniteTopology ℕ) := by
  have h1077 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1077
  have h1076 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1077
    exact (inferInstance))
  exact h1076
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1079 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition513 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1078 : Nonempty (CofiniteTopology ℕ) := condition511
  let : Nonempty (CofiniteTopology ℕ) := h1078
  have h1080 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h1080
  have h1075 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition514 : Nonempty (sp40) := by
  have h1081 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition513
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1081
  have h1074 : Nonempty (sp40) := inferInstance
  exact h1074
private theorem fact515 : ¬(T1Space (sp20)) :=
  have _h1082 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1085 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact517 : ¬(T2Space (sp20)) :=
  have _h1088 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact518 : TopologyByExample.DSpace (sp20) :=
  propLogic12 _ _ fact417 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact519 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic40 _ _ fact418 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic40 _ _ fact419 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact521 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic40 _ _ fact420 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic40 _ _ fact421 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic40 _ _ fact422 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic40 _ _ fact423 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact525 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic40 _ _ fact424 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact526 : CompactSpace (sp20) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact527 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic40 _ _ fact426 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact528 : ¬(PrespectralSpace (sp20)) :=
  propLogic40 _ _ fact427 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact529 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic12 _ _ fact428 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic40 _ _ fact429 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1117 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact532 : ¬(Finite (sp20)) :=
  propLogic40 _ _ fact431 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact533 : ¬(Countable (sp20)) :=
  propLogic40 _ _ fact432 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact534 : FirstCountableTopology (sp20) :=
  propLogic12 _ _ fact433 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact535 : SecondCountableTopology (sp20) :=
  propLogic12 _ _ fact434 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact536 : ¬(BaireSpace (sp20)) :=
  propLogic40 _ _ fact435 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact537 : T0Space (sp20) :=
  propLogic12 _ _ fact436 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact538 : TopologyByExample.TDSpace (sp47) :=
  propLogic12 _ _ fact461 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition539 : Nonempty (sp64) := by
  have h1135 : Nonempty (CofiniteTopology ℕ) := condition511
  let : Nonempty (CofiniteTopology ℕ) := h1135
  have h1134 : Nonempty (sp64) := inferInstance
  exact h1134
private theorem fact540 : ¬(T1Space (sp47)) :=
  have _h1136 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1139 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact542 : ¬(T2Space (sp47)) :=
  have _h1142 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact543 : TopologyByExample.DSpace (sp47) :=
  propLogic12 _ _ fact465 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic40 _ _ fact466 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic40 _ _ fact467 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic40 _ _ fact468 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic40 _ _ fact469 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic40 _ _ fact470 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic40 _ _ fact471 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact550 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic40 _ _ fact472 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact551 : CompactSpace (sp47) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact552 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic40 _ _ fact474 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact553 : ¬(PrespectralSpace (sp47)) :=
  propLogic40 _ _ fact475 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact554 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic12 _ _ fact476 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact555 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic40 _ _ fact477 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact556 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1171 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact557 : ¬(Finite (sp47)) :=
  propLogic40 _ _ fact479 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact558 : ¬(Countable (sp47)) :=
  propLogic40 _ _ fact480 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact559 : FirstCountableTopology (sp47) :=
  propLogic12 _ _ fact481 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact560 : SecondCountableTopology (sp47) :=
  propLogic12 _ _ fact482 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact561 : ¬(BaireSpace (sp47)) :=
  propLogic40 _ _ fact483 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact562 : T0Space (sp47) :=
  propLogic12 _ _ fact484 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact563 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact564 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1188 : Nonempty TopologyByExample.KirchSpace := condition206
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact565 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic67 _ _ _ fact563 fact564 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact566 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic17 _ _ _ fact170 fact565 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact171 fact566 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact568 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic47 _ _ _ fact169 fact195 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact569 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact570 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact571 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact181 fact569 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact573 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact574 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ _ fact573 fact169 fact195 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact575 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact576 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact578 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic119 _ _ _ fact205 fact564 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact579 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic17 _ _ _ fact209 fact578 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact580 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic23 _ _ _ fact200 fact573 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact581 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic91 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact582 : ¬(T1Space (sp14)) :=
  propLogic91 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic91 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact584 : ¬(T2Space (sp14)) :=
  propLogic91 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact631 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic90 _ _ _ fact585 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic90 _ _ _ fact587 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact642 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic90 _ _ _ fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact591 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic91 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact639 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic90 _ _ _ fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic90 _ _ _ fact594 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact611 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic90 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic89 _ _ _ Shared03.fact1057 Shared03.fact627 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic89 _ _ _ Shared03.fact404 fact598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact600 : ¬(CompactSpace (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1050 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact601 : ¬(CompactSpace (sp14)) :=
  propLogic90 _ _ _ fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact602 : LocallyCompactSpace (sp39) :=
  propLogic89 _ _ _ Shared03.fact1056 Shared03.fact636 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : LocallyCompactSpace (sp14) :=
  propLogic89 _ _ _ Shared03.fact403 fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact604 : PrespectralSpace (sp39) :=
  propLogic89 _ _ _ Shared03.fact1054 Shared03.fact621 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact605 : PrespectralSpace (sp14) :=
  propLogic89 _ _ _ Shared03.fact398 fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact606 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic89 _ _ _ Shared02.fact124 Shared03.fact615 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact607 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic89 _ _ _ Shared02.fact276 fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic90 _ _ _ fact608 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic91 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact611 : ¬(Finite (sp14)) :=
  propLogic91 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact612 : Countable (sp39) :=
  propLogic89 _ _ _ Shared03.fact1078 Shared03.fact629 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact613 : Countable (sp14) :=
  propLogic89 _ _ _ Shared03.fact407 fact612 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact614 : FirstCountableTopology (sp39) :=
  propLogic89 _ _ _ Shared03.fact1062 Shared03.fact635 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact615 : FirstCountableTopology (sp14) :=
  propLogic89 _ _ _ Shared03.fact921 fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact616 : SecondCountableTopology (sp39) :=
  propLogic89 _ _ _ Shared03.fact1079 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact617 : SecondCountableTopology (sp14) :=
  propLogic89 _ _ _ Shared03.fact920 fact616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact618 : ¬(BaireSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact619 : ¬(BaireSpace (sp14)) :=
  propLogic90 _ _ _ fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact620 : T0Space (sp39) :=
  propLogic89 _ _ _ Shared03.fact1083 Shared03.fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact621 : T0Space (sp14) :=
  propLogic89 _ _ _ Shared03.fact417 fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact622 : TopologyByExample.TDSpace (sp39) :=
  propLogic89 _ _ _ Shared03.fact1113 Shared03.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : ¬(T1Space (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(T2Space (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic90 _ _ _ Shared03.fact598 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1067 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(Finite (sp39)) :=
  propLogic91 _ _ _ Shared03.fact1060 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(T1Space (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : ¬(T2Space (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : TopologyByExample.DSpace (sp38) :=
  propLogic89 _ _ _ Shared03.fact1074 Shared02.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic90 _ _ _ Shared02.fact520 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact537 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic89 _ _ _ Shared03.fact1057 Shared02.fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : ¬(CompactSpace (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1050 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : LocallyCompactSpace (sp38) :=
  propLogic89 _ _ _ Shared03.fact1056 Shared02.fact536 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : PrespectralSpace (sp38) :=
  propLogic89 _ _ _ Shared03.fact1054 Shared02.fact528 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic89 _ _ _ Shared02.fact124 Shared02.fact525 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1067 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(Finite (sp38)) :=
  propLogic91 _ _ _ Shared03.fact1060 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : Countable (sp38) :=
  propLogic89 _ _ _ Shared03.fact1078 Shared02.fact530 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : FirstCountableTopology (sp38) :=
  propLogic89 _ _ _ Shared03.fact1062 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : SecondCountableTopology (sp38) :=
  propLogic89 _ _ _ Shared03.fact1079 Shared02.fact538 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(BaireSpace (sp38)) :=
  propLogic90 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : T0Space (sp38) :=
  propLogic89 _ _ _ Shared03.fact1083 Shared02.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : TopologyByExample.TDSpace (sp63) :=
  propLogic68 _ _ _ Shared03.fact1113 Shared03.fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : ¬(T1Space (sp63)) :=
  propLogic60 _ _ _ Shared03.fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact665 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(T2Space (sp63)) :=
  propLogic58 _ _ _ Shared03.fact677 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : TopologyByExample.DSpace (sp63) :=
  propLogic68 _ _ _ Shared03.fact1074 Shared03.fact600 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic58 _ _ _ Shared03.fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic68 _ _ _ Shared03.fact1057 Shared03.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : ¬(CompactSpace (sp63)) :=
  propLogic60 _ _ _ Shared03.fact1050 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : LocallyCompactSpace (sp63) :=
  propLogic68 _ _ _ Shared03.fact1056 Shared03.fact622 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : PrespectralSpace (sp63) :=
  propLogic68 _ _ _ Shared03.fact1054 Shared03.fact619 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic68 _ _ _ Shared02.fact124 Shared02.fact232 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic60 _ _ _ Shared03.fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact681 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(Finite (sp63)) :=
  propLogic58 _ _ _ Shared03.fact662 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : Countable (sp63) :=
  propLogic68 _ _ _ Shared03.fact1078 Shared03.fact606 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : FirstCountableTopology (sp63) :=
  propLogic68 _ _ _ Shared03.fact1062 Shared03.fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : SecondCountableTopology (sp63) :=
  propLogic68 _ _ _ Shared03.fact1079 Shared03.fact632 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(BaireSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact609 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : T0Space (sp63) :=
  propLogic68 _ _ _ Shared03.fact1083 Shared03.fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic91 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact678 : ¬(T1Space (sp28)) :=
  propLogic91 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact679 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic91 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact680 : ¬(T2Space (sp28)) :=
  propLogic91 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact681 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1059 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1095 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact683 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1081 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact684 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic91 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact685 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic89 _ _ _ Shared01.fact851 Shared03.fact1077 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact686 : TopologyByExample.BSpace (sp57) :=
  propLogic66 _ _ _ Shared03.fact1053 Shared03.fact1163 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : TopologyByExample.BSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact397 fact686 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact688 : TopologyByExample.CSpace (sp57) :=
  propLogic66 _ _ _ Shared03.fact1073 Shared03.fact1167 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : TopologyByExample.CSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact402 fact688 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact690 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact404 Shared03.fact1058 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact691 : ¬(CompactSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1051 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact692 : LocallyCompactSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact403 Shared03.fact1070 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact693 : PrespectralSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact398 Shared03.fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic66 _ _ _ Shared02.fact124 Shared03.fact1170 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic89 _ _ _ Shared02.fact276 fact694 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact696 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1072 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic91 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact698 : ¬(Finite (sp28)) :=
  propLogic91 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact699 : Countable (sp57) :=
  propLogic66 _ _ _ Shared03.fact1078 Shared03.fact628 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact700 : Countable (sp28) :=
  propLogic89 _ _ _ Shared03.fact407 fact699 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact701 : FirstCountableTopology (sp28) :=
  propLogic89 _ _ _ Shared03.fact921 Shared03.fact1063 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact702 : SecondCountableTopology (sp28) :=
  propLogic89 _ _ _ Shared03.fact920 Shared03.fact1080 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact703 : ¬(BaireSpace (sp28)) :=
  propLogic90 _ _ _ Shared03.fact1047 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact704 : T0Space (sp28) :=
  propLogic89 _ _ _ Shared03.fact417 Shared03.fact1084 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact705 : TopologyByExample.TDSpace (sp57) :=
  propLogic66 _ _ _ Shared03.fact1113 Shared03.fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact706 : AlexandrovDiscrete (sp57) :=
  propLogic66 _ _ _ Shared03.fact1052 Shared03.fact624 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic40 _ _ fact629 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition708 : Nonempty (sp38) := by
  have h1474 : Nonempty TopologyByExample.KhalimskyLine := condition310
  let : Nonempty TopologyByExample.KhalimskyLine := h1474
  have h1473 : Nonempty (sp38) := inferInstance
  exact h1473
private theorem fact709 : ¬(T1Space (sp16)) :=
  have _h1475 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact710 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1478 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact711 : ¬(T2Space (sp16)) :=
  have _h1481 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact712 : TopologyByExample.DSpace (sp16) :=
  propLogic12 _ _ fact633 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact713 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic40 _ _ fact634 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact714 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic40 _ _ fact635 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact715 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic40 _ _ fact636 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact716 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic40 _ _ fact637 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact717 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic40 _ _ fact638 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact718 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic40 _ _ fact639 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact719 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic12 _ _ fact640 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact720 : CompactSpace (sp16) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact721 : LocallyCompactSpace (sp16) :=
  propLogic12 _ _ fact642 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact722 : PrespectralSpace (sp16) :=
  propLogic12 _ _ fact643 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact723 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic12 _ _ fact644 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact724 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic40 _ _ fact645 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact725 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1510 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact726 : ¬(Finite (sp16)) :=
  propLogic40 _ _ fact647 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact727 : Countable (sp16) :=
  propLogic12 _ _ fact648 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact728 : FirstCountableTopology (sp16) :=
  propLogic12 _ _ fact649 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact729 : SecondCountableTopology (sp16) :=
  propLogic12 _ _ fact650 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact730 : ¬(BaireSpace (sp16)) :=
  propLogic40 _ _ fact651 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact731 : T0Space (sp16) :=
  propLogic12 _ _ fact652 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact732 : TopologyByExample.TDSpace (sp43) :=
  propLogic12 _ _ fact653 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition733 : Nonempty (sp63) := by
  have h1528 : Nonempty TopologyByExample.KhalimskyLine := condition310
  let : Nonempty TopologyByExample.KhalimskyLine := h1528
  have h1527 : Nonempty (sp63) := inferInstance
  exact h1527
private theorem fact734 : ¬(T1Space (sp43)) :=
  have _h1529 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1532 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact736 : ¬(T2Space (sp43)) :=
  have _h1535 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact737 : TopologyByExample.DSpace (sp43) :=
  propLogic12 _ _ fact657 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic40 _ _ fact658 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic40 _ _ fact659 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact740 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic40 _ _ fact660 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic40 _ _ fact661 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic40 _ _ fact662 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic40 _ _ fact663 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact744 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic12 _ _ fact664 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact745 : CompactSpace (sp43) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact746 : LocallyCompactSpace (sp43) :=
  propLogic12 _ _ fact666 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact747 : PrespectralSpace (sp43) :=
  propLogic12 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact748 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic12 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic40 _ _ fact669 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1564 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact751 : ¬(Finite (sp43)) :=
  propLogic40 _ _ fact671 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact752 : Countable (sp43) :=
  propLogic12 _ _ fact672 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact753 : FirstCountableTopology (sp43) :=
  propLogic12 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact754 : SecondCountableTopology (sp43) :=
  propLogic12 _ _ fact674 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact755 : ¬(BaireSpace (sp43)) :=
  propLogic40 _ _ fact675 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact756 : T0Space (sp43) :=
  propLogic12 _ _ fact676 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact757 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic40 _ _ fact677 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition758 : Nonempty (sp28) := by
  have h1582 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h1582
  have h1581 : Nonempty (sp28) := inferInstance
  exact h1581
private theorem fact759 : ¬(T1Space (sp8)) :=
  have _h1583 : Nonempty (sp28) := condition758
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1586 : Nonempty (sp28) := condition758
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact761 : ¬(T2Space (sp8)) :=
  have _h1589 : Nonempty (sp28) := condition758
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact762 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic40 _ _ fact681 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact763 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic40 _ _ fact682 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact764 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic40 _ _ fact683 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact765 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic40 _ _ fact684 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact766 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic12 _ _ fact685 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact767 : TopologyByExample.BSpace (sp8) :=
  propLogic12 _ _ fact687 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact768 : TopologyByExample.CSpace (sp8) :=
  propLogic12 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact769 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic12 _ _ fact690 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact770 : CompactSpace (sp8) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact771 : LocallyCompactSpace (sp8) :=
  propLogic12 _ _ fact692 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact772 : PrespectralSpace (sp8) :=
  propLogic12 _ _ fact693 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact773 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic12 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic40 _ _ fact696 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1618 : Nonempty (sp28) := condition758
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact776 : ¬(Finite (sp8)) :=
  propLogic40 _ _ fact698 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact777 : Countable (sp8) :=
  propLogic12 _ _ fact700 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact778 : FirstCountableTopology (sp8) :=
  propLogic12 _ _ fact701 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact779 : SecondCountableTopology (sp8) :=
  propLogic12 _ _ fact702 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact780 : ¬(BaireSpace (sp8)) :=
  propLogic40 _ _ fact703 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact781 : T0Space (sp8) :=
  propLogic12 _ _ fact704 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact782 : TopologyByExample.TDSpace (sp33) :=
  propLogic12 _ _ fact705 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition783 : Nonempty (sp57) := by
  have h1636 : Nonempty TopologyByExample.KhalimskyLine := condition310
  let : Nonempty TopologyByExample.KhalimskyLine := h1636
  have h1635 : Nonempty (sp57) := inferInstance
  exact h1635
private theorem fact784 : ¬(T1Space (sp33)) :=
  have _h1637 : Nonempty (sp57) := condition783
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1640 : Nonempty (sp57) := condition783
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact786 : ¬(T2Space (sp33)) :=
  have _h1643 : Nonempty (sp57) := condition783
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact787 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic40 _ _ Shared03.fact1059 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ Shared03.fact1095 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ Shared03.fact1081 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact790 : AlexandrovDiscrete (sp33) :=
  propLogic12 _ _ fact706 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact791 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic12 _ _ Shared03.fact1077 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact792 : TopologyByExample.BSpace (sp33) :=
  propLogic12 _ _ fact686 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact793 : TopologyByExample.CSpace (sp33) :=
  propLogic12 _ _ fact688 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact794 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic12 _ _ Shared03.fact1058 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact795 : CompactSpace (sp33) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact796 : LocallyCompactSpace (sp33) :=
  propLogic12 _ _ Shared03.fact1070 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact797 : PrespectralSpace (sp33) :=
  propLogic12 _ _ Shared03.fact1055 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact798 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic12 _ _ fact694 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ Shared03.fact1072 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1672 : Nonempty (sp57) := condition783
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact801 : ¬(Finite (sp33)) :=
  propLogic40 _ _ Shared03.fact1061 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact802 : Countable (sp33) :=
  propLogic12 _ _ fact699 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact803 : FirstCountableTopology (sp33) :=
  propLogic12 _ _ Shared03.fact1063 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact804 : SecondCountableTopology (sp33) :=
  propLogic12 _ _ Shared03.fact1080 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact805 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ Shared03.fact1047 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact806 : T0Space (sp33) :=
  propLogic12 _ _ Shared03.fact1084 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact807 : TopologyByExample.TDSpace (sp5) :=
  propLogic12 _ _ fact44 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty (sp65) := by
  have h1690 : Nonempty (sp65) := inferInstance
  exact h1690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition809 : Nonempty (sp23) := by
  have h1691 : Nonempty (sp65) := condition808
  let : Nonempty (sp65) := h1691
  have h1689 : Nonempty (sp23) := inferInstance
  exact h1689
private theorem fact810 : ¬(T1Space (sp5)) :=
  have _h1692 : Nonempty (sp23) := condition809
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1695 : Nonempty (sp23) := condition809
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact812 : ¬(T2Space (sp5)) :=
  have _h1698 : Nonempty (sp23) := condition809
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact813 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic40 _ _ fact54 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic40 _ _ fact56 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic40 _ _ fact58 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic92 _ _ fact61 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic93 _ _ _ fact63 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact818 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic40 _ _ fact74 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact819 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic40 _ _ fact76 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic12 _ _ fact84 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact821 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ fact86 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact822 : LocallyCompactSpace (sp5) :=
  propLogic12 _ _ fact88 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact823 : ¬(PrespectralSpace (sp5)) :=
  propLogic40 _ _ fact89 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact824 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic40 _ _ fact91 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic40 _ _ fact96 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1727 : Nonempty (sp23) := condition809
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact827 : ¬(Finite (sp5)) :=
  propLogic40 _ _ fact100 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact828 : ¬(Countable (sp5)) :=
  propLogic40 _ _ fact105 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact829 : ¬(FirstCountableTopology (sp5)) :=
  propLogic40 _ _ fact110 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact830 : ¬(SecondCountableTopology (sp5)) :=
  propLogic40 _ _ fact113 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact831 : BaireSpace (sp5) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact832 : T0Space (sp5) :=
  propLogic12 _ _ fact119 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact833 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic40 _ _ fact120 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1745 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition835 : Nonempty (sp19) := by
  have h1746 : Nonempty TopologyByExample.SpecRealSpace := condition834
  let : Nonempty TopologyByExample.SpecRealSpace := h1746
  have h1744 : Nonempty (sp19) := inferInstance
  exact h1744
private theorem fact836 : ¬(T1Space (sp3)) :=
  have _h1747 : Nonempty (sp19) := condition835
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact837 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1750 : Nonempty (sp19) := condition835
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact838 : ¬(T2Space (sp3)) :=
  have _h1753 : Nonempty (sp19) := condition835
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact839 : TopologyByExample.DSpace (sp3) :=
  propLogic12 _ _ fact128 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic40 _ _ fact130 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact841 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic40 _ _ fact132 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact842 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic92 _ _ fact134 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact843 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic93 _ _ _ fact136 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic40 _ _ fact138 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic40 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact846 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic12 _ _ fact142 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact847 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ fact144 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact848 : LocallyCompactSpace (sp3) :=
  propLogic12 _ _ fact146 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact849 : ¬(PrespectralSpace (sp3)) :=
  propLogic40 _ _ fact148 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact850 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ fact150 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic40 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1782 : Nonempty (sp19) := condition835
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact853 : ¬(Finite (sp3)) :=
  propLogic40 _ _ fact156 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact854 : ¬(Countable (sp3)) :=
  propLogic40 _ _ fact158 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact855 : ¬(FirstCountableTopology (sp3)) :=
  propLogic40 _ _ fact160 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact856 : ¬(SecondCountableTopology (sp3)) :=
  propLogic40 _ _ fact162 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact857 : BaireSpace (sp3) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact858 : T0Space (sp3) :=
  propLogic12 _ _ fact166 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact859 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h1797 : Nonempty (sp66) := condition45
  have _h1798 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic50 _ _ _ Shared03.fact734 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact860 : ¬(T1Space (sp51)) :=
  have _h1801 : Nonempty (sp66) := condition45
  have _h1802 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic50 _ _ _ Shared03.fact738 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact861 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1805 : Nonempty (sp66) := condition45
  have _h1806 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact862 : ¬(T2Space (sp51)) :=
  have _h1809 : Nonempty (sp66) := condition45
  have _h1810 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact161 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact863 : TopologyByExample.DSpace (sp51) :=
  propLogic14 _ _ _ Shared00.fact154 Shared03.fact720 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact864 : TopologyByExample.SoberSpace (sp51) :=
  propLogic14 _ _ _ Shared00.fact159 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact865 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact866 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1819 : Nonempty (sp66) := condition45
  have _h1820 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact138 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact867 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1823 : Nonempty (sp66) := condition45
  have _h1824 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic49 _ _ _ _ _ Shared00.fact158 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact868 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1827 : Nonempty (sp66) := condition45
  have _h1828 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact137 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact869 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1831 : Nonempty (sp66) := condition45
  have _h1832 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact143 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact870 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic14 _ _ _ Shared00.fact151 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact871 : ¬(CompactSpace (sp51)) :=
  have _h1837 : Nonempty (sp66) := condition45
  have _h1838 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact147 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact872 : LocallyCompactSpace (sp51) :=
  propLogic14 _ _ _ Shared00.fact150 Shared03.fact698 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact873 : ¬(PrespectralSpace (sp51)) :=
  have _h1843 : Nonempty (sp66) := condition45
  have _h1844 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact136 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact874 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1847 : Nonempty (sp66) := condition45
  have _h1848 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic62 _ _ _ _ _ Shared00.fact144 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact875 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1851 : Nonempty (sp66) := condition45
  have _h1852 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact155 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact876 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1855 : Nonempty (sp66) := condition45
  have _h1856 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact162 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact877 : ¬(Finite (sp51)) :=
  have _h1859 : Nonempty (sp66) := condition45
  have _h1860 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact156 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact878 : ¬(Countable (sp51)) :=
  have _h1863 : Nonempty (sp66) := condition45
  have _h1864 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic46 _ _ _ Shared00.fact153 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact879 : ¬(FirstCountableTopology (sp51)) :=
  have _h1867 : Nonempty (sp66) := condition45
  propLogic37 _ _ Shared02.fact738 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : ¬(SecondCountableTopology (sp51)) :=
  have _h1870 : Nonempty (sp66) := condition45
  propLogic37 _ _ Shared01.fact528 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : BaireSpace (sp51) :=
  have _h1873 : Nonempty (sp66) := condition45
  have _h1874 : Nonempty TopologyByExample.SpecRealSpace := condition834
  propLogic43 _ _ _ _ _ _ _ Shared00.fact140 Shared03.fact698 Shared03.fact700 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : T0Space (sp51) :=
  propLogic14 _ _ _ Shared00.fact160 Shared03.fact719 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : TopologyByExample.TDSpace (sp44) :=
  propLogic14 _ _ _ fact42 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1882 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1882
private theorem fact885 : ¬(T1Space (sp44)) :=
  have _h1881 : Nonempty (sp65) := condition808
  have _h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic50 _ _ _ Shared03.fact675 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1886 : Nonempty (sp65) := condition808
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic53 _ _ _ Shared01.fact225 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(T2Space (sp44)) :=
  have _h1890 : Nonempty (sp65) := condition808
  have _h1891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic50 _ _ _ Shared01.fact232 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : TopologyByExample.DSpace (sp65) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact889 : TopologyByExample.DSpace (sp44) :=
  propLogic14 _ _ _ fact888 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact890 : TopologyByExample.SoberSpace (sp65) :=
  propLogic33 _ _ _ _ _ _ _ _ _ _ fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact891 : TopologyByExample.SoberSpace (sp44) :=
  propLogic14 _ _ _ fact890 Shared03.fact492 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic4 _ _ fact891 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp44)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h1904 : Nonempty (sp65) := condition808
  have _h1905 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact60 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h1908 : Nonempty (sp65) := condition808
  have _h1909 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic49 _ _ _ _ _ fact62 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h1912 : Nonempty (sp65) := condition808
  have _h1913 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact73 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h1916 : Nonempty (sp65) := condition808
  have _h1917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact75 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic14 _ _ _ fact82 Shared03.fact504 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : CompactSpace (sp44) :=
  propLogic14 _ _ _ fact79 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : LocallyCompactSpace (sp44) :=
  propLogic14 _ _ _ fact81 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : ¬(PrespectralSpace (sp44)) :=
  have _h1926 : Nonempty (sp65) := condition808
  have _h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact72 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h1930 : Nonempty (sp65) := condition808
  have _h1931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic44 _ _ _ _ _ Shared03.fact498 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h1934 : Nonempty (sp65) := condition808
  have _h1935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact95 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1938 : Nonempty (sp65) := condition808
  have _h1939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact71 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(Finite (sp44)) :=
  have _h1942 : Nonempty (sp65) := condition808
  have _h1943 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact99 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(Countable (sp44)) :=
  have _h1946 : Nonempty (sp65) := condition808
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic46 _ _ _ fact104 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : ¬(FirstCountableTopology (sp44)) :=
  have _h1950 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic37 _ _ fact109 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(SecondCountableTopology (sp44)) :=
  have _h1953 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic37 _ _ fact112 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic14 _ _ _ fact39 fact77 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact909 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic14 _ _ _ fact908 fact77 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact910 : BaireSpace (sp65) :=
  propLogic74 _ _ fact909 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact911 : BaireSpace (sp44) :=
  have _h1962 : Nonempty (sp65) := condition808
  have _h1963 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition884
  propLogic43 _ _ _ _ _ _ _ fact910 Shared03.fact489 Shared03.fact493 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : T0Space (sp44) :=
  propLogic14 _ _ _ fact117 Shared03.fact522 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : TopologyByExample.TDSpace (sp54) :=
  propLogic12 _ _ fact42 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact914 : ¬(T1Space (sp54)) :=
  have _h1970 : Nonempty (sp65) := condition808
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1973 : Nonempty (sp65) := condition808
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact916 : ¬(T2Space (sp54)) :=
  have _h1976 : Nonempty (sp65) := condition808
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact917 : TopologyByExample.DSpace (sp54) :=
  propLogic12 _ _ fact888 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact918 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact919 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic12 _ _ fact918 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact920 : TopologyByExample.SoberSpace (sp54) :=
  propLogic12 _ _ fact890 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic40 _ _ fact60 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic40 _ _ fact62 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic40 _ _ fact73 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic40 _ _ fact75 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact925 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic12 _ _ fact82 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact926 : CompactSpace (sp54) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact927 : LocallyCompactSpace (sp54) :=
  propLogic12 _ _ fact81 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact928 : ¬(PrespectralSpace (sp54)) :=
  propLogic40 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact929 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact930 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic12 _ _ fact929 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact931 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic40 _ _ fact95 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact932 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2009 : Nonempty (sp65) := condition808
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact933 : ¬(Finite (sp54)) :=
  propLogic40 _ _ fact99 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact934 : ¬(Countable (sp54)) :=
  propLogic40 _ _ fact104 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact935 : ¬(FirstCountableTopology (sp54)) :=
  propLogic40 _ _ fact109 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact936 : ¬(SecondCountableTopology (sp54)) :=
  propLogic40 _ _ fact112 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact937 : BaireSpace (sp54) :=
  propLogic12 _ _ fact910 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact938 : T0Space (sp54) :=
  propLogic12 _ _ fact117 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact939 : T2Space (sp65) :=
  propLogic106 _ _ _ fact39 fact77 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact940 : TopologyByExample.TDSpace (sp25) :=
  propLogic68 _ _ _ fact359 Shared02.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(T1Space (sp25)) :=
  propLogic58 _ _ _ Shared02.fact596 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic58 _ _ _ Shared02.fact584 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(T2Space (sp25)) :=
  propLogic58 _ _ _ Shared02.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic58 _ _ _ Shared02.fact580 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic58 _ _ _ Shared02.fact598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic58 _ _ _ Shared02.fact591 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic60 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic60 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic60 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic60 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic60 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : ¬(CompactSpace (sp25)) :=
  propLogic60 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic60 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(PrespectralSpace (sp25)) :=
  propLogic60 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic58 _ _ _ Shared02.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic60 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic60 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(Finite (sp25)) :=
  propLogic60 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(Countable (sp25)) :=
  propLogic60 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : FirstCountableTopology (sp25) :=
  propLogic68 _ _ _ fact406 Shared02.fact583 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : SecondCountableTopology (sp25) :=
  propLogic68 _ _ _ fact405 Shared02.fact587 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact963 : BaireSpace (sp25) :=
  propLogic68 _ _ _ fact962 Shared02.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : T0Space (sp25) :=
  propLogic68 _ _ _ fact410 Shared02.fact594 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact932 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact966 : ¬(T1Space (sp34)) :=
  propLogic58 _ _ _ Shared03.fact936 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact925 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact968 : ¬(T2Space (sp34)) :=
  propLogic58 _ _ _ Shared03.fact938 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact969 : TopologyByExample.DSpace (sp34) :=
  propLogic68 _ _ _ fact416 Shared03.fact917 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact970 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact971 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic68 _ _ _ fact970 Shared03.fact939 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : TopologyByExample.SoberSpace (sp34) :=
  propLogic68 _ _ _ fact380 Shared03.fact931 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact973 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic60 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic60 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic60 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic60 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic60 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(CompactSpace (sp34)) :=
  propLogic60 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic60 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(PrespectralSpace (sp34)) :=
  propLogic60 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic58 _ _ _ Shared03.fact909 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic60 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic60 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(Finite (sp34)) :=
  propLogic60 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : ¬(Countable (sp34)) :=
  propLogic60 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : FirstCountableTopology (sp34) :=
  propLogic68 _ _ _ fact406 Shared03.fact922 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : SecondCountableTopology (sp34) :=
  propLogic68 _ _ _ fact405 Shared03.fact929 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : BaireSpace (sp34) :=
  propLogic68 _ _ _ fact962 Shared03.fact902 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : T0Space (sp34) :=
  propLogic68 _ _ _ fact410 Shared03.fact934 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : TopologyByExample.TDSpace (sp7) :=
  propLogic12 _ _ fact940 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition991 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2128 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition992 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2129 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition991
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2129
  have h2130 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2130
  have h2127 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition993 : Nonempty (sp25) := by
  have h2131 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition992
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2131
  have h2126 : Nonempty (sp25) := inferInstance
  exact h2126
private theorem fact994 : ¬(T1Space (sp7)) :=
  have _h2132 : Nonempty (sp25) := condition993
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact995 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2135 : Nonempty (sp25) := condition993
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact996 : ¬(T2Space (sp7)) :=
  have _h2138 : Nonempty (sp25) := condition993
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact997 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic40 _ _ fact944 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact998 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic40 _ _ fact945 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact999 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic40 _ _ fact946 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic40 _ _ fact947 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic40 _ _ fact948 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic40 _ _ fact949 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic40 _ _ fact950 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic40 _ _ fact951 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1005 : CompactSpace (sp7) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1006 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic40 _ _ fact953 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1007 : ¬(PrespectralSpace (sp7)) :=
  propLogic40 _ _ fact954 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic40 _ _ fact955 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic40 _ _ fact956 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2167 : Nonempty (sp25) := condition993
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1011 : ¬(Finite (sp7)) :=
  propLogic40 _ _ fact958 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1012 : ¬(Countable (sp7)) :=
  propLogic40 _ _ fact959 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1013 : FirstCountableTopology (sp7) :=
  propLogic12 _ _ fact960 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1014 : SecondCountableTopology (sp7) :=
  propLogic12 _ _ fact961 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1015 : BaireSpace (sp7) :=
  propLogic12 _ _ fact963 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1016 : T0Space (sp7) :=
  propLogic12 _ _ fact964 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1017 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic40 _ _ fact965 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1018 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2186 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2186
  have h2187 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h2187
  have h2185 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1019 : Nonempty (sp34) := by
  have h2188 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1018
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2188
  have h2184 : Nonempty (sp34) := inferInstance
  exact h2184
private theorem fact1020 : ¬(T1Space (sp13)) :=
  have _h2189 : Nonempty (sp34) := condition1019
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1021 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2192 : Nonempty (sp34) := condition1019
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1022 : ¬(T2Space (sp13)) :=
  have _h2195 : Nonempty (sp34) := condition1019
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1023 : TopologyByExample.DSpace (sp13) :=
  propLogic12 _ _ fact969 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1024 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic12 _ _ fact971 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1025 : TopologyByExample.SoberSpace (sp13) :=
  propLogic12 _ _ fact972 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1026 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic40 _ _ fact973 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1027 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic40 _ _ fact974 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic40 _ _ fact975 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1029 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic40 _ _ fact976 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1030 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic40 _ _ fact977 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1031 : CompactSpace (sp13) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1032 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic40 _ _ fact979 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1033 : ¬(PrespectralSpace (sp13)) :=
  propLogic40 _ _ fact980 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1034 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic40 _ _ fact981 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic40 _ _ fact982 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1036 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2224 : Nonempty (sp34) := condition1019
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1037 : ¬(Finite (sp13)) :=
  propLogic40 _ _ fact984 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1038 : ¬(Countable (sp13)) :=
  propLogic40 _ _ fact985 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1039 : FirstCountableTopology (sp13) :=
  propLogic12 _ _ fact986 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1040 : SecondCountableTopology (sp13) :=
  propLogic12 _ _ fact987 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1041 : BaireSpace (sp13) :=
  propLogic12 _ _ fact988 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1042 : T0Space (sp13) :=
  propLogic12 _ _ fact989 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1043 : TopologyByExample.TDSpace (sp27) :=
  propLogic12 _ _ fact43 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1044 : Nonempty (sp50) := by
  have h2242 : Nonempty (sp66) := condition45
  let : Nonempty (sp66) := h2242
  have h2243 : Nonempty TopologyByExample.NatUpperSpace := condition46
  let : Nonempty TopologyByExample.NatUpperSpace := h2243
  have h2241 : Nonempty (sp50) := inferInstance
  exact h2241
private theorem fact1045 : ¬(T1Space (sp27)) :=
  have _h2244 : Nonempty (sp50) := condition1044
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2247 : Nonempty (sp50) := condition1044
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1047 : ¬(T2Space (sp27)) :=
  have _h2250 : Nonempty (sp50) := condition1044
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1048 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic40 _ _ fact53 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1049 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic40 _ _ fact55 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1050 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic40 _ _ fact57 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic92 _ _ fact211 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic93 _ _ _ fact212 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic40 _ _ fact213 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic40 _ _ fact214 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1055 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic12 _ _ fact83 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1056 : ¬(CompactSpace (sp27)) :=
  propLogic40 _ _ fact85 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1057 : LocallyCompactSpace (sp27) :=
  propLogic12 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1058 : ¬(PrespectralSpace (sp27)) :=
  propLogic40 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1059 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic40 _ _ fact90 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic40 _ _ fact216 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2279 : Nonempty (sp50) := condition1044
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1062 : ¬(Finite (sp27)) :=
  propLogic40 _ _ fact218 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1063 : ¬(Countable (sp27)) :=
  propLogic40 _ _ fact219 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1064 : FirstCountableTopology (sp27) :=
  propLogic12 _ _ fact221 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1065 : SecondCountableTopology (sp27) :=
  propLogic12 _ _ fact223 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1066 : BaireSpace (sp27) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1067 : T0Space (sp27) :=
  propLogic12 _ _ fact118 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic40 _ _ fact224 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1069 : Nonempty (sp31) := by
  have h2297 : Nonempty (sp66) := condition45
  let : Nonempty (sp66) := h2297
  have h2296 : Nonempty (sp31) := inferInstance
  exact h2296
private theorem fact1070 : ¬(T1Space (sp10)) :=
  have _h2298 : Nonempty (sp31) := condition1069
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2301 : Nonempty (sp31) := condition1069
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1072 : ¬(T2Space (sp10)) :=
  have _h2304 : Nonempty (sp31) := condition1069
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1073 : TopologyByExample.DSpace (sp10) :=
  propLogic12 _ _ fact228 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic40 _ _ fact229 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1075 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic40 _ _ fact230 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic92 _ _ fact231 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic93 _ _ _ fact232 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic40 _ _ fact233 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic40 _ _ fact234 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1080 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic12 _ _ fact235 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1081 : ¬(CompactSpace (sp10)) :=
  propLogic40 _ _ fact236 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1082 : LocallyCompactSpace (sp10) :=
  propLogic12 _ _ fact237 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1083 : ¬(PrespectralSpace (sp10)) :=
  propLogic40 _ _ fact238 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic40 _ _ fact239 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic40 _ _ fact240 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2333 : Nonempty (sp31) := condition1069
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1087 : ¬(Finite (sp10)) :=
  propLogic40 _ _ fact242 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1088 : ¬(Countable (sp10)) :=
  propLogic40 _ _ fact243 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1089 : FirstCountableTopology (sp10) :=
  propLogic12 _ _ fact244 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1090 : SecondCountableTopology (sp10) :=
  propLogic12 _ _ fact245 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1091 : BaireSpace (sp10) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1092 : T0Space (sp10) :=
  propLogic12 _ _ fact247 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h2348 : Nonempty (sp66) := condition45
  have _h2349 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic50 _ _ _ Shared03.fact413 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1094 : ¬(T1Space (sp48)) :=
  have _h2352 : Nonempty (sp66) := condition45
  have _h2353 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic50 _ _ _ Shared03.fact935 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2356 : Nonempty (sp66) := condition45
  have _h2357 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1096 : ¬(T2Space (sp48)) :=
  have _h2360 : Nonempty (sp66) := condition45
  have _h2361 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact161 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1097 : TopologyByExample.DSpace (sp48) :=
  propLogic14 _ _ _ Shared00.fact154 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1098 : TopologyByExample.SoberSpace (sp48) :=
  propLogic14 _ _ _ Shared00.fact159 Shared03.fact900 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1099 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1098 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2370 : Nonempty (sp66) := condition45
  have _h2371 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact138 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1101 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2374 : Nonempty (sp66) := condition45
  have _h2375 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic49 _ _ _ _ _ Shared00.fact158 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2378 : Nonempty (sp66) := condition45
  have _h2379 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact137 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1103 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2382 : Nonempty (sp66) := condition45
  have _h2383 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact143 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1104 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic14 _ _ _ Shared00.fact151 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1105 : ¬(CompactSpace (sp48)) :=
  have _h2388 : Nonempty (sp66) := condition45
  have _h2389 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact147 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1106 : LocallyCompactSpace (sp48) :=
  propLogic14 _ _ _ Shared00.fact150 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1107 : ¬(PrespectralSpace (sp48)) :=
  have _h2394 : Nonempty (sp66) := condition45
  have _h2395 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact136 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1108 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2398 : Nonempty (sp66) := condition45
  have _h2399 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic62 _ _ _ _ _ Shared00.fact144 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2402 : Nonempty (sp66) := condition45
  have _h2403 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact155 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2406 : Nonempty (sp66) := condition45
  have _h2407 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact162 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1111 : ¬(Finite (sp48)) :=
  have _h2410 : Nonempty (sp66) := condition45
  have _h2411 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact156 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1112 : ¬(Countable (sp48)) :=
  have _h2414 : Nonempty (sp66) := condition45
  have _h2415 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic46 _ _ _ Shared00.fact153 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1113 : FirstCountableTopology (sp48) :=
  propLogic14 _ _ _ fact220 Shared03.fact921 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1114 : SecondCountableTopology (sp48) :=
  propLogic14 _ _ _ fact222 Shared03.fact920 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1115 : BaireSpace (sp48) :=
  have _h2422 : Nonempty (sp66) := condition45
  have _h2423 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic43 _ _ _ _ _ _ _ Shared00.fact140 Shared03.fact403 Shared03.fact901 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1116 : T0Space (sp48) :=
  propLogic14 _ _ _ Shared00.fact160 Shared03.fact417 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1117 : TopologyByExample.TDSpace (sp52) :=
  propLogic34 _ _ Shared00.fact142 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1118 : ¬(T1Space (sp52)) :=
  have _h2430 : Nonempty (sp66) := condition45
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2433 : Nonempty (sp66) := condition45
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1120 : ¬(T2Space (sp52)) :=
  have _h2436 : Nonempty (sp66) := condition45
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1121 : TopologyByExample.DSpace (sp52) :=
  propLogic34 _ _ Shared00.fact154 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1122 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic34 _ _ fact12 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1123 : TopologyByExample.SoberSpace (sp52) :=
  propLogic34 _ _ Shared00.fact159 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic37 _ _ Shared00.fact138 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic94 _ _ _ Shared00.fact158 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact137 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact143 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1128 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic34 _ _ Shared00.fact151 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1129 : ¬(CompactSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact147 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1130 : LocallyCompactSpace (sp52) :=
  propLogic34 _ _ Shared00.fact150 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1131 : ¬(PrespectralSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact136 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact144 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic35 _ _ Shared00.fact155 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2465 : Nonempty (sp66) := condition45
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1135 : ¬(Finite (sp52)) :=
  propLogic35 _ _ Shared00.fact156 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1136 : ¬(Countable (sp52)) :=
  propLogic35 _ _ Shared00.fact153 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1137 : FirstCountableTopology (sp52) :=
  propLogic34 _ _ fact220 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1138 : SecondCountableTopology (sp52) :=
  propLogic34 _ _ fact222 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1139 : BaireSpace (sp52) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1140 : T0Space (sp52) :=
  propLogic34 _ _ Shared00.fact160 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic40 _ _ fact296 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1142 : Nonempty (sp9) := by
  have h2483 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition513
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2483
  have h2482 : Nonempty (sp9) := inferInstance
  exact h2482
private theorem fact1143 : ¬(T1Space (sp0)) :=
  have _h2484 : Nonempty (sp9) := condition1142
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2487 : Nonempty (sp9) := condition1142
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1145 : ¬(T2Space (sp0)) :=
  have _h2490 : Nonempty (sp9) := condition1142
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1146 : TopologyByExample.DSpace (sp0) :=
  propLogic12 _ _ fact301 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1147 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ fact302 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1148 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ fact303 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic92 _ _ fact304 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic93 _ _ _ fact305 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic40 _ _ fact306 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic40 _ _ fact307 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1153 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic12 _ _ fact309 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1154 : ¬(CompactSpace (sp0)) :=
  propLogic40 _ _ fact313 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1155 : LocallyCompactSpace (sp0) :=
  propLogic12 _ _ fact315 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1156 : PrespectralSpace (sp0) :=
  propLogic12 _ _ fact317 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1157 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic40 _ _ fact319 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic40 _ _ fact321 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2519 : Nonempty (sp9) := condition1142
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1160 : ¬(Finite (sp0)) :=
  propLogic40 _ _ fact323 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1161 : ¬(Countable (sp0)) :=
  propLogic40 _ _ fact325 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1162 : FirstCountableTopology (sp0) :=
  propLogic12 _ _ fact327 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1163 : SecondCountableTopology (sp0) :=
  propLogic12 _ _ fact329 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1164 : BaireSpace (sp0) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1165 : T0Space (sp0) :=
  propLogic12 _ _ fact332 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1166 : TopologyByExample.TDSpace (sp12) :=
  propLogic12 _ _ fact333 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1167 : Nonempty (sp35) := by
  have h2537 : Nonempty TopologyByExample.KhalimskyLine := condition310
  let : Nonempty TopologyByExample.KhalimskyLine := h2537
  have h2536 : Nonempty (sp35) := inferInstance
  exact h2536
private theorem fact1168 : ¬(T1Space (sp12)) :=
  have _h2538 : Nonempty (sp35) := condition1167
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2541 : Nonempty (sp35) := condition1167
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1170 : ¬(T2Space (sp12)) :=
  have _h2544 : Nonempty (sp35) := condition1167
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1171 : TopologyByExample.DSpace (sp12) :=
  propLogic12 _ _ fact337 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic40 _ _ fact338 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic40 _ _ fact339 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic92 _ _ fact340 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic93 _ _ _ fact341 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic40 _ _ fact342 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic40 _ _ fact343 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic12 _ _ fact344 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1179 : ¬(CompactSpace (sp12)) :=
  propLogic40 _ _ fact345 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1180 : LocallyCompactSpace (sp12) :=
  propLogic12 _ _ fact346 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1181 : PrespectralSpace (sp12) :=
  propLogic12 _ _ fact347 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic40 _ _ fact348 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic40 _ _ fact349 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2573 : Nonempty (sp35) := condition1167
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1185 : ¬(Finite (sp12)) :=
  propLogic40 _ _ fact351 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1186 : ¬(Countable (sp12)) :=
  propLogic40 _ _ fact352 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1187 : FirstCountableTopology (sp12) :=
  propLogic12 _ _ fact353 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1188 : SecondCountableTopology (sp12) :=
  propLogic12 _ _ fact354 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1189 : BaireSpace (sp12) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1190 : T0Space (sp12) :=
  propLogic12 _ _ fact356 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1191 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic91 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1192 : ¬(T1Space (sp24)) :=
  propLogic91 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1193 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic91 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1194 : ¬(T2Space (sp24)) :=
  propLogic91 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1195 : TopologyByExample.DSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact899 fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1196 : TopologyByExample.SoberSpace (sp49) :=
  propLogic15 _ _ _ Shared02.fact149 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1197 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1196 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1198 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact901 fact1197 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1199 : TopologyByExample.SoberSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact900 fact1196 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic91 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1201 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2609 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2610 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic61 _ _ _ _ _ Shared03.fact464 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic90 _ _ _ fact1201 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2615 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2616 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1204 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic90 _ _ _ fact1203 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1205 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2621 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2622 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact426 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic90 _ _ _ fact1205 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact404 fact308 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1208 : ¬(CompactSpace (sp24)) :=
  propLogic90 _ _ _ fact312 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1209 : LocallyCompactSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact403 fact314 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1210 : PrespectralSpace (sp24) :=
  propLogic89 _ _ _ Shared03.fact398 fact316 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1211 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic90 _ _ _ fact318 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic90 _ _ _ fact320 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic91 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1214 : ¬(Finite (sp24)) :=
  propLogic91 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1215 : ¬(Countable (sp24)) :=
  propLogic90 _ _ _ fact324 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1216 : FirstCountableTopology (sp24) :=
  propLogic89 _ _ _ Shared03.fact921 fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1217 : SecondCountableTopology (sp24) :=
  propLogic89 _ _ _ Shared03.fact920 fact328 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1218 : BaireSpace (sp49) :=
  have _h2649 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic63 _ _ _ _ _ _ _ Shared03.fact1117 Shared03.fact431 Shared03.fact433 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1219 : BaireSpace (sp24) :=
  propLogic89 _ _ _ Shared00.fact172 fact1218 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1220 : T0Space (sp24) :=
  propLogic89 _ _ _ Shared03.fact417 fact331 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1221 : TopologyByExample.TDSpace (sp49) :=
  propLogic15 _ _ _ Shared03.fact1113 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1222 : ¬(T1Space (sp49)) :=
  have _h2658 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic60 _ _ _ Shared03.fact1088 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2662 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2663 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic57 _ _ _ Shared03.fact459 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1224 : ¬(T2Space (sp49)) :=
  have _h2666 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact480 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2670 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2674 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2675 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact420 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1227 : ¬(Finite (sp49)) :=
  have _h2678 : Nonempty TopologyByExample.KhalimskyLine := condition310
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition311
  propLogic58 _ _ _ Shared03.fact453 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1228 : TopologyByExample.TDSpace (sp55) :=
  propLogic66 _ _ _ fact359 Shared02.fact592 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1229 : ¬(T1Space (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1039 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1014 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1231 : ¬(T2Space (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1041 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1232 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1009 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1233 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1234 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic46 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic46 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic46 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic46 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic46 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(CompactSpace (sp55)) :=
  propLogic46 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic46 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(PrespectralSpace (sp55)) :=
  propLogic46 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic66 _ _ _ fact391 Shared03.fact1197 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic46 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic46 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(Finite (sp55)) :=
  propLogic46 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(Countable (sp55)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : FirstCountableTopology (sp55) :=
  propLogic66 _ _ _ fact406 Shared03.fact1135 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : SecondCountableTopology (sp55) :=
  propLogic66 _ _ _ fact405 Shared03.fact1147 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : BaireSpace (sp55) :=
  propLogic66 _ _ _ fact962 Shared03.fact993 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : T0Space (sp55) :=
  propLogic66 _ _ _ fact410 Shared03.fact1033 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic40 _ _ fact412 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1253 : ¬(T1Space (sp18)) :=
  have _h2732 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2735 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1255 : ¬(T2Space (sp18)) :=
  have _h2738 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1256 : TopologyByExample.DSpace (sp18) :=
  propLogic12 _ _ fact417 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1257 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic40 _ _ fact418 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1258 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic40 _ _ fact419 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic92 _ _ fact420 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic93 _ _ _ fact421 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic40 _ _ fact422 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic40 _ _ fact423 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1263 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic40 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1264 : ¬(CompactSpace (sp18)) :=
  propLogic40 _ _ fact425 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1265 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic40 _ _ fact426 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1266 : ¬(PrespectralSpace (sp18)) :=
  propLogic40 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1267 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1268 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic40 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2767 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1270 : ¬(Finite (sp18)) :=
  propLogic40 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1271 : ¬(Countable (sp18)) :=
  propLogic40 _ _ fact432 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1272 : FirstCountableTopology (sp18) :=
  propLogic12 _ _ fact433 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1273 : SecondCountableTopology (sp18) :=
  propLogic12 _ _ fact434 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1274 : BaireSpace (sp18) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1275 : T0Space (sp18) :=
  propLogic12 _ _ fact436 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1276 : TopologyByExample.TDSpace (sp45) :=
  propLogic12 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1277 : ¬(T1Space (sp45)) :=
  have _h2784 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2787 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1279 : ¬(T2Space (sp45)) :=
  have _h2790 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1280 : TopologyByExample.DSpace (sp45) :=
  propLogic12 _ _ fact465 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1281 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic40 _ _ fact466 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1282 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic40 _ _ fact467 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic92 _ _ fact468 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic93 _ _ _ fact469 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic40 _ _ fact470 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic40 _ _ fact471 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1287 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic40 _ _ fact472 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1288 : ¬(CompactSpace (sp45)) :=
  propLogic40 _ _ fact473 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1289 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic40 _ _ fact474 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1290 : ¬(PrespectralSpace (sp45)) :=
  propLogic40 _ _ fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic12 _ _ fact476 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic40 _ _ fact477 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2819 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1294 : ¬(Finite (sp45)) :=
  propLogic40 _ _ fact479 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1295 : ¬(Countable (sp45)) :=
  propLogic40 _ _ fact480 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1296 : FirstCountableTopology (sp45) :=
  propLogic12 _ _ fact481 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1297 : SecondCountableTopology (sp45) :=
  propLogic12 _ _ fact482 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1298 : BaireSpace (sp45) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1299 : T0Space (sp45) :=
  propLogic12 _ _ fact484 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1300 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : ¬(T1Space (sp58)) :=
  propLogic50 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : ¬(T2Space (sp58)) :=
  propLogic50 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : TopologyByExample.DSpace (sp58) :=
  propLogic66 _ _ _ fact416 Shared03.fact899 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic66 _ _ _ fact970 Shared03.fact901 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : TopologyByExample.SoberSpace (sp58) :=
  propLogic66 _ _ _ fact380 Shared03.fact900 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic46 _ _ _ fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic46 _ _ _ fact371 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic46 _ _ _ fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic46 _ _ _ fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic46 _ _ _ fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : ¬(CompactSpace (sp58)) :=
  propLogic46 _ _ _ fact385 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic46 _ _ _ fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(PrespectralSpace (sp58)) :=
  propLogic46 _ _ _ fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic66 _ _ _ fact391 Shared02.fact276 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic46 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic46 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : ¬(Finite (sp58)) :=
  propLogic46 _ _ _ fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : ¬(Countable (sp58)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : FirstCountableTopology (sp58) :=
  propLogic66 _ _ _ fact406 Shared03.fact921 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : SecondCountableTopology (sp58) :=
  propLogic66 _ _ _ fact405 Shared03.fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : BaireSpace (sp58) :=
  propLogic66 _ _ _ fact962 Shared00.fact172 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : T0Space (sp58) :=
  propLogic66 _ _ _ fact410 Shared03.fact417 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : TopologyByExample.TDSpace (sp30) :=
  propLogic12 _ _ fact1228 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1325 : Nonempty (sp55) := by
  have h2885 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition991
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2885
  have h2884 : Nonempty (sp55) := inferInstance
  exact h2884
private theorem fact1326 : ¬(T1Space (sp30)) :=
  have _h2886 : Nonempty (sp55) := condition1325
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2889 : Nonempty (sp55) := condition1325
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1328 : ¬(T2Space (sp30)) :=
  have _h2892 : Nonempty (sp55) := condition1325
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1329 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic40 _ _ fact1232 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic40 _ _ fact1233 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1331 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic40 _ _ fact1234 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic40 _ _ fact1235 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic40 _ _ fact1236 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic40 _ _ fact1237 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic40 _ _ fact1238 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1336 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic40 _ _ fact1239 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1337 : CompactSpace (sp30) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1338 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic40 _ _ fact1241 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1339 : ¬(PrespectralSpace (sp30)) :=
  propLogic40 _ _ fact1242 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1340 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic12 _ _ fact1243 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic40 _ _ fact1244 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2921 : Nonempty (sp55) := condition1325
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1343 : ¬(Finite (sp30)) :=
  propLogic40 _ _ fact1246 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1344 : ¬(Countable (sp30)) :=
  propLogic40 _ _ fact1247 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1345 : FirstCountableTopology (sp30) :=
  propLogic12 _ _ fact1248 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1346 : SecondCountableTopology (sp30) :=
  propLogic12 _ _ fact1249 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1347 : BaireSpace (sp30) :=
  propLogic12 _ _ fact1250 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1348 : T0Space (sp30) :=
  propLogic12 _ _ fact1251 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic35 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1350 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1349 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic35 _ _ fact519 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1352 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1351 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1353 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1354 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2948 : Nonempty (sp40) := condition514
  propLogic42 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1355 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic37 _ _ fact1354 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1356 : ¬(T2Space (sp4)) :=
  propLogic21 _ _ _ fact1353 fact1355 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1357 : TopologyByExample.DSpace (sp4) :=
  propLogic34 _ _ fact518 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1358 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic35 _ _ fact520 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1359 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic37 _ _ fact521 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1360 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact522 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1361 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic35 _ _ fact523 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1362 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic35 _ _ fact524 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1363 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic35 _ _ fact525 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1364 : CompactSpace (sp4) :=
  propLogic34 _ _ fact526 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1365 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic35 _ _ fact527 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1366 : ¬(PrespectralSpace (sp4)) :=
  propLogic35 _ _ fact528 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1367 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic34 _ _ fact529 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1368 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic35 _ _ fact530 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1369 : PreconnectedSpace (sp4) :=
  propLogic3 _ _ fact1353 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1370 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1368 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic24 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1372 : ¬(Finite (sp4)) :=
  propLogic35 _ _ fact532 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1373 : ¬(Countable (sp4)) :=
  propLogic35 _ _ fact533 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1374 : FirstCountableTopology (sp4) :=
  propLogic34 _ _ fact534 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1375 : SecondCountableTopology (sp4) :=
  propLogic34 _ _ fact535 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1376 : BaireSpace (sp4) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1377 : T0Space (sp4) :=
  propLogic34 _ _ fact537 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1378 : TopologyByExample.TDSpace (sp22) :=
  propLogic34 _ _ fact538 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1379 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1380 : PreconnectedSpace (sp22) :=
  propLogic3 _ _ fact1379 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1381 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic30 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1382 : PreconnectedSpace (sp47) :=
  propLogic30 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1383 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic58 _ _ _ Shared01.fact133 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1384 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic112 _ _ fact1383 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1385 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic58 _ _ _ Shared01.fact118 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1386 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic40 _ _ fact1385 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1387 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic114 _ _ _ _ fact540 fact1384 fact1386 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1388 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic115 _ _ _ fact1382 fact1387 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1389 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1388 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1390 : ¬(T1Space (sp22)) :=
  propLogic59 _ _ _ _ fact1380 fact1381 fact1389 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1391 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic35 _ _ fact544 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1392 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1391 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1393 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have _h3027 : Nonempty (sp64) := condition539
  propLogic42 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1394 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic37 _ _ fact1393 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1395 : ¬(T2Space (sp22)) :=
  propLogic21 _ _ _ fact1379 fact1394 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1396 : TopologyByExample.DSpace (sp22) :=
  propLogic34 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic35 _ _ fact545 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic37 _ _ fact546 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic94 _ _ _ fact547 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic35 _ _ fact548 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic35 _ _ fact549 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1402 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic35 _ _ fact550 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1403 : CompactSpace (sp22) :=
  propLogic34 _ _ fact551 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1404 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic35 _ _ fact552 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1405 : ¬(PrespectralSpace (sp22)) :=
  propLogic35 _ _ fact553 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1406 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic34 _ _ fact554 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic35 _ _ fact555 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1408 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1407 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic24 _ _ _ fact1380 fact1408 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1410 : ¬(Finite (sp22)) :=
  propLogic35 _ _ fact557 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1411 : ¬(Countable (sp22)) :=
  propLogic35 _ _ fact558 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1412 : FirstCountableTopology (sp22) :=
  propLogic34 _ _ fact559 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1413 : SecondCountableTopology (sp22) :=
  propLogic34 _ _ fact560 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1414 : BaireSpace (sp22) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1415 : T0Space (sp22) :=
  propLogic34 _ _ fact562 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic40 _ _ fact1300 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1417 : Nonempty (sp58) := by
  have h3075 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3075
  have h3074 : Nonempty (sp58) := inferInstance
  exact h3074
private theorem fact1418 : ¬(T1Space (sp36)) :=
  have _h3076 : Nonempty (sp58) := condition1417
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3079 : Nonempty (sp58) := condition1417
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1420 : ¬(T2Space (sp36)) :=
  have _h3082 : Nonempty (sp58) := condition1417
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1421 : TopologyByExample.DSpace (sp36) :=
  propLogic12 _ _ fact1304 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1422 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic12 _ _ fact1305 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1423 : TopologyByExample.SoberSpace (sp36) :=
  propLogic12 _ _ fact1306 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic40 _ _ fact1307 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic40 _ _ fact1308 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic40 _ _ fact1309 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic40 _ _ fact1310 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1428 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic40 _ _ fact1311 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1429 : CompactSpace (sp36) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1430 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic40 _ _ fact1313 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1431 : ¬(PrespectralSpace (sp36)) :=
  propLogic40 _ _ fact1314 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1432 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic12 _ _ fact1315 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic40 _ _ fact1316 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3111 : Nonempty (sp58) := condition1417
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1435 : ¬(Finite (sp36)) :=
  propLogic40 _ _ fact1318 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1436 : ¬(Countable (sp36)) :=
  propLogic40 _ _ fact1319 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1437 : FirstCountableTopology (sp36) :=
  propLogic12 _ _ fact1320 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1438 : SecondCountableTopology (sp36) :=
  propLogic12 _ _ fact1321 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1439 : BaireSpace (sp36) :=
  propLogic12 _ _ fact1322 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1440 : T0Space (sp36) :=
  propLogic12 _ _ fact1323 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1441 : TopologyByExample.TDSpace (sp62) :=
  propLogic12 _ _ fact359 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1442 : TopologyByExample.UltraconnectedSpace (sp62) :=
  propLogic30 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1443 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic40 _ _ fact368 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1444 : ¬(IndiscreteTopology (sp62)) :=
  propLogic0 _ _ fact1443 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1445 : ¬(R0Space (sp62)) :=
  propLogic10 _ _ _ fact1442 fact1444 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp62)))
private theorem fact1446 : ¬(T1Space (sp62)) :=
  propLogic1 _ _ fact1445 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp62)))
private theorem fact1447 : FirstCountableTopology (sp62) :=
  propLogic12 _ _ fact406 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1448 : WeaklyLocallyCompactSpace (sp62) :=
  propLogic30 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1449 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1450 : ¬(TopologyByExample.SemiregularSpace (sp62)) :=
  propLogic92 _ _ fact1449 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1451 : ¬(RegularSpace (sp62)) :=
  propLogic0 _ _ fact1450 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp62)))
private theorem fact1452 : ¬(T2Space (sp62)) :=
  propLogic88 _ _ _ fact1448 fact1451 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp62)))
private theorem fact1453 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic24 _ _ _ fact1447 fact1452 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp62)))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic0 _ _ fact1453 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1455 : TopologyByExample.DSpace (sp62) :=
  propLogic12 _ _ fact416 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1456 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic12 _ _ fact970 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1457 : TopologyByExample.SoberSpace (sp62) :=
  propLogic12 _ _ fact380 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic40 _ _ fact369 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1459 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic40 _ _ fact371 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1460 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic40 _ _ fact377 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1461 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic40 _ _ fact376 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1462 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic40 _ _ fact381 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1463 : CompactSpace (sp62) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1464 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic40 _ _ fact375 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1465 : ¬(PrespectralSpace (sp62)) :=
  propLogic40 _ _ fact388 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1466 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic12 _ _ fact391 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1467 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic40 _ _ fact393 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1468 : PreconnectedSpace (sp62) :=
  propLogic30 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic24 _ _ _ fact1468 fact1444 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1470 : ¬(Finite (sp62)) :=
  propLogic40 _ _ fact400 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1471 : ¬(Countable (sp62)) :=
  propLogic40 _ _ fact403 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1472 : SecondCountableTopology (sp62) :=
  propLogic12 _ _ fact405 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1473 : BaireSpace (sp62) :=
  propLogic12 _ _ fact962 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1474 : T0Space (sp62) :=
  propLogic12 _ _ fact410 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1475 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic40 _ _ fact581 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1476 : Nonempty (sp14) := by
  have h3195 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3195
  have h3194 : Nonempty (sp14) := inferInstance
  exact h3194
private theorem fact1477 : ¬(T1Space (sp1)) :=
  have _h3196 : Nonempty (sp14) := condition1476
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1478 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3199 : Nonempty (sp14) := condition1476
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1479 : ¬(T2Space (sp1)) :=
  have _h3202 : Nonempty (sp14) := condition1476
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1480 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic40 _ _ fact586 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1481 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic40 _ _ fact588 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1482 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic40 _ _ fact590 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic92 _ _ fact591 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1484 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic93 _ _ _ fact593 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1485 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic40 _ _ fact595 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1486 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic40 _ _ fact597 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1487 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic12 _ _ fact599 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1488 : ¬(CompactSpace (sp1)) :=
  propLogic40 _ _ fact601 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1489 : LocallyCompactSpace (sp1) :=
  propLogic12 _ _ fact603 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1490 : PrespectralSpace (sp1) :=
  propLogic12 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic12 _ _ fact607 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic40 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3231 : Nonempty (sp14) := condition1476
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1494 : ¬(Finite (sp1)) :=
  propLogic40 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1495 : Countable (sp1) :=
  propLogic12 _ _ fact613 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1496 : FirstCountableTopology (sp1) :=
  propLogic12 _ _ fact615 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1497 : SecondCountableTopology (sp1) :=
  propLogic12 _ _ fact617 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1498 : BaireSpace (sp1) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1499 : T0Space (sp1) :=
  propLogic12 _ _ fact621 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1500 : TopologyByExample.TDSpace (sp17) :=
  propLogic12 _ _ fact622 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1501 : Nonempty (sp39) := by
  have h3249 : Nonempty TopologyByExample.KhalimskyLine := condition310
  let : Nonempty TopologyByExample.KhalimskyLine := h3249
  have h3248 : Nonempty (sp39) := inferInstance
  exact h3248
private theorem fact1502 : ¬(T1Space (sp17)) :=
  have _h3250 : Nonempty (sp39) := condition1501
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3253 : Nonempty (sp39) := condition1501
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1504 : ¬(T2Space (sp17)) :=
  have _h3256 : Nonempty (sp39) := condition1501
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1505 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic40 _ _ fact585 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic40 _ _ fact587 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic40 _ _ fact589 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic92 _ _ fact626 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic93 _ _ _ fact592 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic40 _ _ fact594 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic40 _ _ fact596 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic12 _ _ fact598 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1513 : ¬(CompactSpace (sp17)) :=
  propLogic40 _ _ fact600 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1514 : LocallyCompactSpace (sp17) :=
  propLogic12 _ _ fact602 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1515 : PrespectralSpace (sp17) :=
  propLogic12 _ _ fact604 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic12 _ _ fact606 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic40 _ _ fact608 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3285 : Nonempty (sp39) := condition1501
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1519 : ¬(Finite (sp17)) :=
  propLogic40 _ _ fact628 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1520 : Countable (sp17) :=
  propLogic12 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1521 : FirstCountableTopology (sp17) :=
  propLogic12 _ _ fact614 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1522 : SecondCountableTopology (sp17) :=
  propLogic12 _ _ fact616 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1523 : BaireSpace (sp17) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1524 : T0Space (sp17) :=
  propLogic12 _ _ fact620 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic40 _ _ fact629 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1526 : ¬(T1Space (sp15)) :=
  have _h3302 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3305 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1528 : ¬(T2Space (sp15)) :=
  have _h3308 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1529 : TopologyByExample.DSpace (sp15) :=
  propLogic12 _ _ fact633 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic40 _ _ fact634 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic40 _ _ fact635 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic92 _ _ fact636 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic93 _ _ _ fact637 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic40 _ _ fact638 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic40 _ _ fact639 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic12 _ _ fact640 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1537 : ¬(CompactSpace (sp15)) :=
  propLogic40 _ _ fact641 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1538 : LocallyCompactSpace (sp15) :=
  propLogic12 _ _ fact642 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1539 : PrespectralSpace (sp15) :=
  propLogic12 _ _ fact643 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1540 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic12 _ _ fact644 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic40 _ _ fact645 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3337 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1543 : ¬(Finite (sp15)) :=
  propLogic40 _ _ fact647 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1544 : Countable (sp15) :=
  propLogic12 _ _ fact648 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1545 : FirstCountableTopology (sp15) :=
  propLogic12 _ _ fact649 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1546 : SecondCountableTopology (sp15) :=
  propLogic12 _ _ fact650 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1547 : BaireSpace (sp15) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1548 : T0Space (sp15) :=
  propLogic12 _ _ fact652 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1549 : TopologyByExample.TDSpace (sp41) :=
  propLogic12 _ _ fact653 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1550 : ¬(T1Space (sp41)) :=
  have _h3354 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3357 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1552 : ¬(T2Space (sp41)) :=
  have _h3360 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1553 : TopologyByExample.DSpace (sp41) :=
  propLogic12 _ _ fact657 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic40 _ _ fact658 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1555 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic40 _ _ fact659 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic92 _ _ fact660 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic93 _ _ _ fact661 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1558 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic40 _ _ fact662 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1559 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic40 _ _ fact663 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic12 _ _ fact664 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1561 : ¬(CompactSpace (sp41)) :=
  propLogic40 _ _ fact665 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1562 : LocallyCompactSpace (sp41) :=
  propLogic12 _ _ fact666 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1563 : PrespectralSpace (sp41) :=
  propLogic12 _ _ fact667 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic12 _ _ fact668 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic40 _ _ fact669 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3389 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1567 : ¬(Finite (sp41)) :=
  propLogic40 _ _ fact671 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1568 : Countable (sp41) :=
  propLogic12 _ _ fact672 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1569 : FirstCountableTopology (sp41) :=
  propLogic12 _ _ fact673 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1570 : SecondCountableTopology (sp41) :=
  propLogic12 _ _ fact674 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1571 : BaireSpace (sp41) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1572 : T0Space (sp41) :=
  propLogic12 _ _ fact676 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1573 : TopologyByExample.DSpace (sp53) :=
  propLogic68 _ _ _ Shared03.fact899 Shared03.fact1074 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1574 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic68 _ _ _ Shared03.fact901 Shared02.fact155 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1575 : TopologyByExample.SoberSpace (sp53) :=
  propLogic68 _ _ _ Shared03.fact900 Shared02.fact149 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1576 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact851 Shared03.fact1075 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1577 : BaireSpace (sp53) :=
  propLogic68 _ _ _ Shared00.fact172 Shared03.fact1117 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1578 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic35 _ _ fact707 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1579 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1578 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic35 _ _ fact713 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1580 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1582 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1583 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3426 : Nonempty (sp38) := condition708
  propLogic42 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1584 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic37 _ _ fact1583 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1585 : ¬(T2Space (sp2)) :=
  propLogic21 _ _ _ fact1582 fact1584 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1586 : TopologyByExample.DSpace (sp2) :=
  propLogic34 _ _ fact712 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1587 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic35 _ _ fact714 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic37 _ _ fact715 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1589 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic94 _ _ _ fact716 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1590 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic35 _ _ fact717 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1591 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic35 _ _ fact718 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1592 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic34 _ _ fact719 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1593 : CompactSpace (sp2) :=
  propLogic34 _ _ fact720 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1594 : LocallyCompactSpace (sp2) :=
  propLogic34 _ _ fact721 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1595 : PrespectralSpace (sp2) :=
  propLogic34 _ _ fact722 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1596 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic34 _ _ fact723 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1597 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic35 _ _ fact724 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1598 : PreconnectedSpace (sp2) :=
  propLogic3 _ _ fact1582 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1599 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1597 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic24 _ _ _ fact1598 fact1599 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1601 : ¬(Finite (sp2)) :=
  propLogic35 _ _ fact726 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1602 : Countable (sp2) :=
  propLogic34 _ _ fact727 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1603 : FirstCountableTopology (sp2) :=
  propLogic34 _ _ fact728 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1604 : SecondCountableTopology (sp2) :=
  propLogic34 _ _ fact729 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1605 : BaireSpace (sp2) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1606 : T0Space (sp2) :=
  propLogic34 _ _ fact731 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1607 : TopologyByExample.TDSpace (sp21) :=
  propLogic34 _ _ fact732 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1608 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1609 : PreconnectedSpace (sp21) :=
  propLogic3 _ _ fact1608 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1610 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic30 _ («conditional_rule.closed-extension-isolated-point» (X := (sp43)))
private theorem fact1611 : PreconnectedSpace (sp43) :=
  propLogic30 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1612 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact133 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1613 : ¬(TopologyByExample.HasDispersionPoint (sp43)) :=
  propLogic112 _ _ fact1612 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1614 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic58 _ _ _ Shared01.fact118 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1615 : ¬(CompletelyNormalSpace (sp43)) :=
  propLogic40 _ _ fact1614 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1616 : ¬(TopologyByExample.BiconnectedSpace (sp43)) :=
  propLogic114 _ _ _ _ fact734 fact1613 fact1615 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp43)) (h1 := h1) (h3 := h3))
private theorem fact1617 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic115 _ _ _ fact1611 fact1616 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp43)))
private theorem fact1618 : ¬(Subsingleton (sp21)) :=
  propLogic1 _ _ fact1617 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1619 : ¬(T1Space (sp21)) :=
  propLogic59 _ _ _ _ fact1609 fact1610 fact1618 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1620 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic35 _ _ fact738 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1621 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1620 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1622 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3505 : Nonempty (sp63) := condition733
  propLogic42 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1623 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic37 _ _ fact1622 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1624 : ¬(T2Space (sp21)) :=
  propLogic21 _ _ _ fact1608 fact1623 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1625 : TopologyByExample.DSpace (sp21) :=
  propLogic34 _ _ fact737 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1626 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic35 _ _ fact739 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1627 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic37 _ _ fact740 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1628 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic94 _ _ _ fact741 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1629 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic35 _ _ fact742 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1630 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic35 _ _ fact743 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1631 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic34 _ _ fact744 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1632 : CompactSpace (sp21) :=
  propLogic34 _ _ fact745 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1633 : LocallyCompactSpace (sp21) :=
  propLogic34 _ _ fact746 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1634 : PrespectralSpace (sp21) :=
  propLogic34 _ _ fact747 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1635 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic34 _ _ fact748 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1636 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic35 _ _ fact749 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1637 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1636 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1638 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic24 _ _ _ fact1609 fact1637 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1639 : ¬(Finite (sp21)) :=
  propLogic35 _ _ fact751 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1640 : Countable (sp21) :=
  propLogic34 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1641 : FirstCountableTopology (sp21) :=
  propLogic34 _ _ fact753 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1642 : SecondCountableTopology (sp21) :=
  propLogic34 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1643 : BaireSpace (sp21) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1644 : T0Space (sp21) :=
  propLogic34 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1645 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic40 _ _ Shared01.fact824 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1646 : Nonempty (sp53) := by
  have h3553 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  let : Nonempty TopologyByExample.NatTopScottSpace := h3553
  have h3552 : Nonempty (sp53) := inferInstance
  exact h3552
private theorem fact1647 : ¬(T1Space (sp29)) :=
  have _h3554 : Nonempty (sp53) := condition1646
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1648 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3557 : Nonempty (sp53) := condition1646
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1649 : ¬(T2Space (sp29)) :=
  have _h3560 : Nonempty (sp53) := condition1646
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1650 : TopologyByExample.DSpace (sp29) :=
  propLogic12 _ _ fact1573 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1651 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic12 _ _ fact1574 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1652 : TopologyByExample.SoberSpace (sp29) :=
  propLogic12 _ _ fact1575 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1653 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic40 _ _ Shared01.fact799 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1654 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic12 _ _ fact1576 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1655 : TopologyByExample.BSpace (sp29) :=
  propLogic12 _ _ Shared01.fact801 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1656 : TopologyByExample.CSpace (sp29) :=
  propLogic12 _ _ Shared01.fact803 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1657 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic12 _ _ Shared01.fact813 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1658 : CompactSpace (sp29) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1659 : LocallyCompactSpace (sp29) :=
  propLogic12 _ _ Shared01.fact821 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1660 : PrespectralSpace (sp29) :=
  propLogic12 _ _ Shared01.fact810 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1661 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic12 _ _ Shared01.fact807 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1662 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic40 _ _ Shared01.fact822 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3589 : Nonempty (sp53) := condition1646
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1664 : ¬(Finite (sp29)) :=
  propLogic40 _ _ Shared01.fact816 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1665 : Countable (sp29) :=
  propLogic12 _ _ Shared01.fact815 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1666 : FirstCountableTopology (sp29) :=
  propLogic12 _ _ Shared01.fact819 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1667 : SecondCountableTopology (sp29) :=
  propLogic12 _ _ Shared01.fact823 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1668 : BaireSpace (sp29) :=
  propLogic12 _ _ fact1577 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1669 : T0Space (sp29) :=
  propLogic12 _ _ Shared01.fact825 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1670 : TopologyByExample.TDSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1113 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1671 : ¬(T1Space (sp60)) :=
  have _h3606 : Nonempty TopologyByExample.KhalimskyLine := condition310
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1672 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3609 : Nonempty TopologyByExample.KhalimskyLine := condition310
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1673 : ¬(T2Space (sp60)) :=
  have _h3612 : Nonempty TopologyByExample.KhalimskyLine := condition310
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1674 : TopologyByExample.DSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1074 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1675 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic12 _ _ Shared02.fact155 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1676 : TopologyByExample.SoberSpace (sp60) :=
  propLogic12 _ _ Shared02.fact149 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1677 : AlexandrovDiscrete (sp60) :=
  propLogic12 _ _ Shared03.fact1052 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1678 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic12 _ _ Shared03.fact1075 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1679 : TopologyByExample.BSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1053 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1680 : TopologyByExample.CSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1073 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1681 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1057 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1682 : CompactSpace (sp60) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1683 : LocallyCompactSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1056 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1684 : PrespectralSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1054 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1685 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic12 _ _ Shared02.fact124 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1686 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic40 _ _ Shared03.fact1071 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1687 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3641 : Nonempty TopologyByExample.KhalimskyLine := condition310
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1688 : ¬(Finite (sp60)) :=
  propLogic40 _ _ Shared03.fact1060 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1689 : Countable (sp60) :=
  propLogic12 _ _ Shared03.fact1078 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1690 : FirstCountableTopology (sp60) :=
  propLogic12 _ _ Shared03.fact1062 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1691 : SecondCountableTopology (sp60) :=
  propLogic12 _ _ Shared03.fact1079 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1692 : BaireSpace (sp60) :=
  propLogic12 _ _ Shared03.fact1117 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1693 : T0Space (sp60) :=
  propLogic12 _ _ Shared03.fact1083 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared01.fact408, fact2, fact3, fact4, Shared01.fact381, Shared01.fact414, Shared01.fact405, Shared01.fact351, Shared01.fact399, Shared01.fact357, Shared01.fact359, Shared01.fact370, Shared00.fact674, Shared01.fact388, Shared01.fact368, Shared01.fact362, Shared01.fact392, fact5, Shared01.fact384, Shared01.fact376, Shared01.fact386, Shared01.fact401, fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false Shared01.fact408) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared01.fact381) (dec_false Shared01.fact414) (dec_false Shared01.fact405) (dec_false Shared01.fact351) (dec_false Shared01.fact399) (dec_false Shared01.fact357) (dec_false Shared01.fact359) (dec_false Shared01.fact370) (dec_false Shared00.fact674) (dec_false Shared01.fact388) (dec_false Shared01.fact368) (dec_false Shared01.fact362) (dec_false Shared01.fact392) (dec_false fact5) (dec_false Shared01.fact384) (dec_false Shared01.fact376) (dec_false Shared01.fact386) (dec_false Shared01.fact401) (dec_false fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.fact412, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact7, fact8, fact9, fact10, fact11, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact31, realises6⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨Shared01.fact409, fact33, fact34, fact35, Shared01.fact382, Shared01.fact415, Shared01.fact406, Shared01.fact352, Shared01.fact400, Shared01.fact358, Shared01.fact360, Shared01.fact371, Shared01.fact364, Shared01.fact389, Shared01.fact369, Shared01.fact363, Shared01.fact393, fact36, Shared01.fact385, Shared01.fact377, Shared01.fact387, Shared01.fact402, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false Shared01.fact409) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true Shared01.fact382) (dec_false Shared01.fact415) (dec_false Shared01.fact406) (dec_false Shared01.fact352) (dec_false Shared01.fact400) (dec_false Shared01.fact358) (dec_false Shared01.fact360) (dec_false Shared01.fact371) (dec_true Shared01.fact364) (dec_false Shared01.fact389) (dec_false Shared01.fact369) (dec_false Shared01.fact363) (dec_false Shared01.fact393) (dec_false fact36) (dec_false Shared01.fact385) (dec_false Shared01.fact377) (dec_false Shared01.fact387) (dec_false Shared01.fact402) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared01.fact413, realises16⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact44, fact48, fact50, fact52, fact54, fact56, fact58, fact61, fact63, fact74, fact76, fact84, fact86, fact88, fact89, fact91, fact96, fact97, fact100, fact105, fact110, fact113, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact44) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact61) (dec_false fact63) (dec_false fact74) (dec_false fact76) (dec_true fact84) (dec_false fact86) (dec_true fact88) (dec_false fact89) (dec_false fact91) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact119, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact120, fact121, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact120) (dec_false fact121) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_true fact142) (dec_false fact144) (dec_true fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact166, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact167, fact168, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact167) (dec_true fact168) (dec_false fact123) (dec_false fact125) (dec_true fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_true fact141) (dec_false fact143) (dec_true fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact165, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact172, fact173, fact175, fact176, fact178, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact192, fact193, fact198, fact199, fact201, fact202, fact203, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact172) (dec_true fact173) (dec_true fact175) (dec_true fact176) (dec_true fact178) (dec_true fact180) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact192) (dec_false fact193) (dec_false fact198) (dec_false fact199) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact210, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact43, fact47, fact49, fact51, fact53, fact55, fact57, fact211, fact212, fact213, fact214, fact83, fact85, fact87, fact215, fact90, fact216, fact217, fact218, fact219, fact221, fact223, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact43) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_false fact57) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact83) (dec_false fact85) (dec_true fact87) (dec_false fact215) (dec_false fact90) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact221) (dec_true fact223) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact118, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact247, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact248, fact249, fact250, fact251, fact253, fact255, fact257, fact258, fact260, fact262, fact264, fact266, fact268, fact270, fact272, fact274, fact276, fact277, fact278, fact280, fact282, fact284, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_false fact262) (dec_false fact264) (dec_true fact266) (dec_false fact268) (dec_true fact270) (dec_true fact272) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_true fact282) (dec_true fact284) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact288, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact289, fact290, fact291, fact292, fact252, fact254, fact256, fact293, fact259, fact261, fact263, fact265, fact267, fact269, fact271, fact273, fact275, fact294, fact295, fact279, fact281, fact283, fact285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact252) (dec_false fact254) (dec_false fact256) (dec_false fact293) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_true fact265) (dec_false fact267) (dec_true fact269) (dec_true fact271) (dec_false fact273) (dec_false fact275) (dec_false fact294) (dec_false fact295) (dec_false fact279) (dec_true fact281) (dec_true fact283) (dec_false fact285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact287, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact296, fact297, fact298, fact299, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact309, fact313, fact315, fact317, fact319, fact321, fact322, fact323, fact325, fact327, fact329, fact330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact309) (dec_false fact313) (dec_true fact315) (dec_true fact317) (dec_false fact319) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact325) (dec_true fact327) (dec_true fact329) (dec_false fact330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact332, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact356, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact370, fact372, fact378, fact379, fact382, fact386, fact387, fact389, fact392, fact394, fact397, fact401, fact404, fact407, fact408, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact370) (dec_false fact372) (dec_false fact378) (dec_false fact379) (dec_false fact382) (dec_false fact386) (dec_false fact387) (dec_false fact389) (dec_true fact392) (dec_false fact394) (dec_false fact397) (dec_false fact401) (dec_false fact404) (dec_true fact407) (dec_true fact408) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact411, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact412, fact413, fact414, fact415, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact436, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_true fact458) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact460, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_true fact482) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact484, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact485, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact485) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact509, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact510, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact510) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact537, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact538, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact538) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact562, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact171, fact170, fact174, fact169, fact177, fact179, fact181, fact566, fact567, fact571, fact570, fact572, fact575, fact569, fact576, fact191, fact577, fact197, fact579, fact200, fact573, fact580, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact171) (dec_true fact170) (dec_true fact174) (dec_true fact169) (dec_true fact177) (dec_true fact179) (dec_true fact181) (dec_false fact566) (dec_false fact567) (dec_false fact571) (dec_false fact570) (dec_false fact572) (dec_false fact575) (dec_false fact569) (dec_false fact576) (dec_true fact191) (dec_false fact577) (dec_false fact197) (dec_false fact579) (dec_true fact200) (dec_true fact573) (dec_true fact580) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact209, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact581, fact582, fact583, fact584, fact586, fact588, fact590, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact610, fact611, fact613, fact615, fact617, fact619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_false fact597) (dec_true fact599) (dec_false fact601) (dec_true fact603) (dec_true fact605) (dec_true fact607) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact613) (dec_true fact615) (dec_true fact617) (dec_false fact619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact621, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact622, fact623, fact624, fact625, fact585, fact587, fact589, fact626, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact627, fact628, fact612, fact614, fact616, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact626) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_true fact598) (dec_false fact600) (dec_true fact602) (dec_true fact604) (dec_true fact606) (dec_false fact608) (dec_false fact627) (dec_false fact628) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact620, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_true fact642) (dec_true fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_true fact649) (dec_true fact650) (dec_false fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact652, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact676, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact687, fact689, fact690, fact691, fact692, fact693, fact695, fact696, fact697, fact698, fact700, fact701, fact702, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact687) (dec_true fact689) (dec_true fact690) (dec_false fact691) (dec_true fact692) (dec_true fact693) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact704, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact705, Shared03.fact1089, Shared03.fact1069, Shared03.fact1094, Shared03.fact1059, Shared03.fact1095, Shared03.fact1081, fact706, Shared03.fact1077, fact686, fact688, Shared03.fact1058, Shared03.fact1051, Shared03.fact1070, Shared03.fact1055, fact694, Shared03.fact1072, Shared03.fact1096, Shared03.fact1061, fact699, Shared03.fact1063, Shared03.fact1080, Shared03.fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact705) (dec_false Shared03.fact1089) (dec_false Shared03.fact1069) (dec_false Shared03.fact1094) (dec_false Shared03.fact1059) (dec_false Shared03.fact1095) (dec_false Shared03.fact1081) (dec_true fact706) (dec_true Shared03.fact1077) (dec_true fact686) (dec_true fact688) (dec_true Shared03.fact1058) (dec_false Shared03.fact1051) (dec_true Shared03.fact1070) (dec_true Shared03.fact1055) (dec_true fact694) (dec_false Shared03.fact1072) (dec_false Shared03.fact1096) (dec_false Shared03.fact1061) (dec_true fact699) (dec_true Shared03.fact1063) (dec_true Shared03.fact1080) (dec_false Shared03.fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1084, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact707, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact707) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_false fact730)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact731, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact732, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact732) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact756, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact757, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact757) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact781, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact782, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact782) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_true fact803) (dec_true fact804) (dec_false fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact806, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact807, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact807) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact832, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact833, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact833) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact858, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact859, fact860, fact861, fact862, fact863, fact865, fact864, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_true fact865) (dec_true fact864) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact882, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact883, fact885, fact886, fact887, fact889, fact892, fact891, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact883) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact889) (dec_true fact892) (dec_true fact891) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact912, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact913, fact914, fact915, fact916, fact917, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_false fact928) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact938, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact42, fact41, fact65, fact939, fact888, fact918, fact890, fact60, fact62, fact73, fact75, fact82, fact79, fact81, fact72, fact929, fact95, fact71, fact99, fact104, fact109, fact112, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact42) (dec_true fact41) (dec_true fact65) (dec_true fact939) (dec_true fact888) (dec_true fact918) (dec_true fact890) (dec_false fact60) (dec_false fact62) (dec_false fact73) (dec_false fact75) (dec_true fact82) (dec_true fact79) (dec_true fact81) (dec_false fact72) (dec_true fact929) (dec_false fact95) (dec_false fact71) (dec_false fact99) (dec_false fact104) (dec_false fact109) (dec_false fact112) (dec_true fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact117, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_true fact961) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact964, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact965, fact966, fact967, fact968, fact969, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact989, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact990, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact990) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1016, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1017, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1017) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1042, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1043, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1043) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1067, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1068, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1068) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1092, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1093, fact1094, fact1095, fact1096, fact1097, fact1099, fact1098, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1099) (dec_true fact1098) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_true fact1114) (dec_true fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1116, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_true fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1140, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.fact142, Shared00.fact141, Shared00.fact157, Shared00.fact161, Shared00.fact154, fact12, Shared00.fact159, Shared00.fact138, Shared00.fact158, Shared00.fact137, Shared00.fact143, Shared00.fact151, Shared00.fact147, Shared00.fact150, Shared00.fact136, Shared00.fact144, Shared00.fact155, Shared00.fact162, Shared00.fact156, Shared00.fact153, fact220, fact222, Shared00.fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared00.fact142) (dec_true Shared00.fact141) (dec_false Shared00.fact157) (dec_false Shared00.fact161) (dec_true Shared00.fact154) (dec_true fact12) (dec_true Shared00.fact159) (dec_false Shared00.fact138) (dec_false Shared00.fact158) (dec_false Shared00.fact137) (dec_false Shared00.fact143) (dec_true Shared00.fact151) (dec_false Shared00.fact147) (dec_true Shared00.fact150) (dec_false Shared00.fact136) (dec_false Shared00.fact144) (dec_false Shared00.fact155) (dec_false Shared00.fact162) (dec_false Shared00.fact156) (dec_false Shared00.fact153) (dec_true fact220) (dec_true fact222) (dec_true Shared00.fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared00.fact160, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1141, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1141) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1165, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1166, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1166) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1190, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1191, fact1192, fact1193, fact1194, fact1195, fact1198, fact1199, fact1200, fact1202, fact1204, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_true fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1220, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1221, fact1222, fact1223, fact1224, fact300, fact1197, fact1196, fact1225, fact1201, fact1203, fact1205, fact308, fact312, fact314, fact316, fact318, fact320, fact1226, fact1227, fact324, fact326, fact328, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact300) (dec_true fact1197) (dec_true fact1196) (dec_false fact1225) (dec_false fact1201) (dec_false fact1203) (dec_false fact1205) (dec_true fact308) (dec_false fact312) (dec_true fact314) (dec_true fact316) (dec_false fact318) (dec_false fact320) (dec_false fact1226) (dec_false fact1227) (dec_false fact324) (dec_true fact326) (dec_true fact328) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact331, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1251, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1275, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1299, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1323, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact359, fact358, fact390, fact357, fact416, fact970, fact380, fact369, fact371, fact377, fact376, fact381, fact385, fact375, fact388, fact391, fact393, fact396, fact400, fact403, fact406, fact405, fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact359) (dec_true fact358) (dec_true fact390) (dec_true fact357) (dec_true fact416) (dec_true fact970) (dec_true fact380) (dec_false fact369) (dec_false fact371) (dec_false fact377) (dec_false fact376) (dec_false fact381) (dec_false fact385) (dec_false fact375) (dec_false fact388) (dec_true fact391) (dec_false fact393) (dec_false fact396) (dec_false fact400) (dec_false fact403) (dec_true fact406) (dec_true fact405) (dec_true fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact410, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1324, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1324) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1348, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1349, fact1350, fact1352, fact1356, fact1357, fact1351, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1349) (dec_false fact1350) (dec_false fact1352) (dec_false fact1356) (dec_true fact1357) (dec_false fact1351) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1377, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1378, fact1390, fact1392, fact1395, fact1396, fact1391, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1378) (dec_false fact1390) (dec_false fact1392) (dec_false fact1395) (dec_true fact1396) (dec_false fact1391) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1415, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1416, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1416) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1440, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1441, fact1446, fact1454, fact1452, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1469, fact1470, fact1471, fact1447, fact1472, fact1473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1441) (dec_false fact1446) (dec_false fact1454) (dec_false fact1452) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1447) (dec_true fact1472) (dec_true fact1473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1474, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1475, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1475) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1499, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1500, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1500) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1524, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1548, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1572, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact824, Shared01.fact826, Shared01.fact820, Shared01.fact827, fact1573, fact1574, fact1575, Shared01.fact799, fact1576, Shared01.fact801, Shared01.fact803, Shared01.fact813, Shared01.fact808, Shared01.fact821, Shared01.fact810, Shared01.fact807, Shared01.fact822, Shared01.fact828, Shared01.fact816, Shared01.fact815, Shared01.fact819, Shared01.fact823, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact824) (dec_false Shared01.fact826) (dec_false Shared01.fact820) (dec_false Shared01.fact827) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false Shared01.fact799) (dec_true fact1576) (dec_true Shared01.fact801) (dec_true Shared01.fact803) (dec_true Shared01.fact813) (dec_false Shared01.fact808) (dec_true Shared01.fact821) (dec_true Shared01.fact810) (dec_true Shared01.fact807) (dec_false Shared01.fact822) (dec_false Shared01.fact828) (dec_false Shared01.fact816) (dec_true Shared01.fact815) (dec_true Shared01.fact819) (dec_true Shared01.fact823) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact825, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact1113, Shared03.fact1088, Shared03.fact1068, Shared03.fact1093, Shared03.fact1074, Shared02.fact155, Shared02.fact149, Shared03.fact1052, Shared03.fact1075, Shared03.fact1053, Shared03.fact1073, Shared03.fact1057, Shared03.fact1050, Shared03.fact1056, Shared03.fact1054, Shared02.fact124, Shared03.fact1071, Shared03.fact1067, Shared03.fact1060, Shared03.fact1078, Shared03.fact1062, Shared03.fact1079, Shared03.fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact1113) (dec_false Shared03.fact1088) (dec_false Shared03.fact1068) (dec_false Shared03.fact1093) (dec_true Shared03.fact1074) (dec_true Shared02.fact155) (dec_true Shared02.fact149) (dec_true Shared03.fact1052) (dec_true Shared03.fact1075) (dec_true Shared03.fact1053) (dec_true Shared03.fact1073) (dec_true Shared03.fact1057) (dec_false Shared03.fact1050) (dec_true Shared03.fact1056) (dec_true Shared03.fact1054) (dec_true Shared02.fact124) (dec_false Shared03.fact1071) (dec_false Shared03.fact1067) (dec_false Shared03.fact1060) (dec_true Shared03.fact1078) (dec_true Shared03.fact1062) (dec_true Shared03.fact1079) (dec_true Shared03.fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact1083, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1578, fact1579, fact1581, fact1585, fact1586, fact1580, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1578) (dec_false fact1579) (dec_false fact1581) (dec_false fact1585) (dec_true fact1586) (dec_false fact1580) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1606, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1607, fact1619, fact1621, fact1624, fact1625, fact1620, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1607) (dec_false fact1619) (dec_false fact1621) (dec_false fact1624) (dec_true fact1625) (dec_false fact1620) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_false fact1636) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1644, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1645, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1645) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1669, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1693, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
