/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBlowUpCovering
public import TopologyByExample.Spaces.LiphamConeCorkscrew
public import TopologyByExample.Spaces.LiphamConeFranklin
public import TopologyByExample.Spaces.LiphamConeDoubleArrow
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.TinyBundle049
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.OrderPairs
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Spaces.LeafBundle010

/-!
# Values of the cone blow-ups of the planar Cantor tree space

Each cone blow-up below has the punctured Cantor tree biconnected set as its graph part, so the
laws of `TopologyByExample.Theorems.ConeBlowUpCovering` reduce its properties to those of the fibre.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

namespace ConeBlowUpValues

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums LiphamConeCorkscrew LiphamConeFranklin
  LiphamConeDoubleArrow S2MillerRefinements

attribute [local instance] planar_infinite ArensSquare.nonempty
  NaturalsContinuumPower.separableSpace
  DeletedRatNiemytzkiCorkscrew.nonempty RationalSequence.scatteredSpace

/-! ### The base -/

/-- The planar biconnected space is not compact. -/
theorem not_compactSpace_planar : ¬CompactSpace Planar := fun _ ↦
  planar_not_complete isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- The planar biconnected space has cardinality `𝔠`. -/
theorem cardinality_planar : #Planar = 𝔠 := by
  refine cardinalityContinuum_of_secondCountable_t0_not_less fun h ↦ ?_
  have := PolishSpaces.zeroDimensional_of_completelyRegular_small (X := Planar) h
  have := indiscreteTopology_of_preconnectedSpace (X := Planar)
  exact not_compactSpace_planar inferInstance

section General

variable {D : Type} [TopologicalSpace D] [Nonempty D] [SeparableSpace D]

/-- No cone blow-up of the planar space is pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.not_pseudocompactSpace not_compactSpace_planar

/-- No cone blow-up of the planar space is sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.not_sequentiallyDiscreteSpace planar_isPreconnected_compl_singleton
    (toFinite {planarPoint}).infinite_compl.nontrivial

/-- The cone blow-up over a fibre with at most `𝔠` points has cardinality `𝔠`. -/
theorem cardinality (h : #D ≤ 𝔠) : #(ConeBlowUp Planar planarPoint D) = 𝔠 :=
  ConeBlowUp.cardinality cardinality_planar h

end General

/-! ### The fibres -/

/-- The power `ℕ ^ 𝔠` has more than `𝔠` points. -/
theorem naturalsPower_not_le : ¬#NaturalsContinuumPower ≤ 𝔠 := fun h ↦
  ((cantor 𝔠).trans_le (NaturalsContinuumPower.cardinality.ge.trans h)).false

/-- A sum with a summand of more than `𝔠` points has more than `𝔠` points. -/
theorem sum_not_le {A : Type} (B : Type) (h : ¬#A ≤ 𝔠) : ¬#(B ⊕ A) ≤ 𝔠 := fun hs ↦
  h ((mk_le_of_injective Sum.inr_injective).trans hs)

/-- The sum of two spaces with at most `𝔠` points has at most `𝔠` points. -/
theorem sum_le {A B : Type} (hA : #A ≤ 𝔠) (hB : #B ≤ 𝔠) : #(A ⊕ B) ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hA hB).trans (add_eq_self aleph0_le_continuum).le

/-- The Sorgenfrey line has at most `𝔠` points. -/
theorem real_le : #SorgenfreyLine ≤ 𝔠 := mk_real.le

/-- The Sorgenfrey plane has at most `𝔠` points. -/
theorem real_prod_le : #(SorgenfreyLine × SorgenfreyLine) ≤ 𝔠 := by
  rw [mk_prod, lift_id']
  exact (mul_le_mul' real_le real_le).trans (mul_eq_self aleph0_le_continuum).le

/-- Arens's square has at most `𝔠` points. -/
theorem arens_le : #ArensSquare ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum

/-! ### The deleted rational corkscrew -/

/-- The cone blow-up of the planar space over the deleted rational corkscrew has cardinality `𝔠`.
-/
theorem corkscrewCone_cardinality : #CorkscrewCone = 𝔠 :=
  cardinality OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c.le

/-- The cone blow-up of the planar space over the deleted rational corkscrew is countably
metacompact. -/
theorem corkscrewCone_countablyMetacompactSpace : CountablyMetacompactSpace CorkscrewCone :=
  ConeBlowUp.countablyMetacompactSpace_iff.mpr
    DeletedRatNiemytzkiCorkscrew.countablyMetacompactSpace

/-- The deleted rational corkscrew is not countably paracompact. -/
theorem corkscrew_not_countablyParacompactSpace : ¬CountablyParacompactSpace Corkscrew :=
  not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le
    OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum

/-- The cone blow-up of the planar space over the deleted rational corkscrew is not countably
paracompact. -/
theorem corkscrewCone_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace CorkscrewCone :=
  ConeBlowUp.not_countablyParacompactSpace_of_not corkscrew_not_countablyParacompactSpace

/-- The deleted rational corkscrew is functionally Hausdorff. -/
theorem corkscrew_functionallyHausdorffSpace : FunctionallyHausdorffSpace Corkscrew :=
  have := CorkscrewFunctions.deleted_totallySeparated
  functionallyHausdorffSpace_of_totallySeparatedSpace

/-- The cone blow-up of the planar space over the deleted rational corkscrew is functionally
Hausdorff. -/
theorem corkscrewCone_functionallyHausdorffSpace : FunctionallyHausdorffSpace CorkscrewCone :=
  have := corkscrew_functionallyHausdorffSpace
  inferInstance

/-! ### Fibres with a power of the integers -/

/-- The cone blow-up over the sum of the corkscrew and `ℕ ^ 𝔠` has more than `𝔠` points. -/
theorem corkscrewNatPowerCone_cardinality : ¬#CorkscrewNatPowerCone ≤ 𝔠 :=
  ConeBlowUp.not_cardinality_le (sum_not_le _ naturalsPower_not_le)

/-- The cone blow-up over the sum of the corkscrew and `ℕ ^ 𝔠` is not countably metacompact. -/
theorem corkscrewNatPowerCone_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace CorkscrewNatPowerCone := fun h ↦
  NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    (countablyMetacompactSpace_sum_iff.mp (ConeBlowUp.countablyMetacompactSpace_iff.mp h)).2

/-- The cone blow-up over the sum of the corkscrew and `ℕ ^ 𝔠` is not countably tight. -/
theorem corkscrewNatPowerCone_not_countablyTightSpace :
    ¬CountablyTightSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_countablyTightSpace_of_not fun h ↦
    NaturalsContinuumPower.not_tight (CompactHausdorff.countablyTightSpace_sum_iff.mp h).2

/-- The cone blow-up over the sum of the corkscrew and `ℕ ^ 𝔠` is functionally Hausdorff. -/
theorem corkscrewNatPowerCone_functionallyHausdorffSpace :
    FunctionallyHausdorffSpace CorkscrewNatPowerCone :=
  have := corkscrew_functionallyHausdorffSpace
  have : FunctionallyHausdorffSpace (Corkscrew ⊕ NaturalsContinuumPower) :=
    functionallyHausdorffSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  inferInstance

/-- The cone blow-up over the sum of Arens's square and `ℕ ^ 𝔠` has more than `𝔠` points. -/
theorem arensNatPowerCone_cardinality : ¬#ArensNatPowerCone ≤ 𝔠 :=
  ConeBlowUp.not_cardinality_le (sum_not_le _ naturalsPower_not_le)

/-- The cone blow-up over the sum of Arens's square and `ℕ ^ 𝔠` is not countably metacompact. -/
theorem arensNatPowerCone_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace ArensNatPowerCone := fun h ↦
  NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    (countablyMetacompactSpace_sum_iff.mp (ConeBlowUp.countablyMetacompactSpace_iff.mp h)).2

/-- The cone blow-up over the sum of Arens's square and `ℕ ^ 𝔠` is not countably tight. -/
theorem arensNatPowerCone_not_countablyTightSpace : ¬CountablyTightSpace ArensNatPowerCone :=
  ConeBlowUp.not_countablyTightSpace_of_not fun h ↦
    NaturalsContinuumPower.not_tight (CompactHausdorff.countablyTightSpace_sum_iff.mp h).2

/-- The cone blow-up over `ℕ ^ 𝔠` has more than `𝔠` points. -/
theorem natPowerCone_cardinality : ¬#NatPowerCone ≤ 𝔠 :=
  ConeBlowUp.not_cardinality_le naturalsPower_not_le

/-- The cone blow-up over `ℕ ^ 𝔠` is not countably metacompact. -/
theorem natPowerCone_not_countablyMetacompactSpace : ¬CountablyMetacompactSpace NatPowerCone :=
  ConeBlowUp.not_countablyMetacompactSpace_of_not
    NaturalsPowerMetacompact.not_countablyMetacompactContinuum

/-- The cone blow-up over `ℕ ^ 𝔠` is not countably tight. -/
theorem natPowerCone_not_countablyTightSpace : ¬CountablyTightSpace NatPowerCone :=
  ConeBlowUp.not_countablyTightSpace_of_not NaturalsContinuumPower.not_tight

/-! ### Fibres with the Arens square -/

/-- A cone blow-up whose fibre has Arens's square as a summand is not a Urysohn space. -/
theorem not_t25Space_arens {A : Type} [TopologicalSpace A] [Nonempty A] [SeparableSpace A] :
    ¬T25Space (ConeBlowUp Planar planarPoint (ArensSquare ⊕ A)) :=
  ConeBlowUp.not_t25Space_of_not fun h ↦ ArensSquare.not_t25Space (t25Space_sum_iff.mp h).1

/-- The cone blow-up over the sum of Arens's square and a regular space is semiregular. -/
theorem semiregularSpace_arens {A : Type} [TopologicalSpace A] [Nonempty A] [SeparableSpace A]
    [RegularSpace A] : SemiregularSpace (ConeBlowUp Planar planarPoint (ArensSquare ⊕ A)) :=
  have : SemiregularSpace (ArensSquare ⊕ A) :=
    semiregularSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  ConeBlowUp.semiregularSpace

/-- The Sorgenfrey line is metacompact. -/
theorem metacompactSpace_sorgenfreyLine : MetacompactSpace SorgenfreyLine :=
  have := SorgenfreyLine.generalizedOrdered
  have : CountablyMetacompactSpace SorgenfreyLine := countablyMetacompact_go
  metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

/-- The cone blow-up over the sum of Arens's square and the Sorgenfrey line has cardinality `𝔠`. -/
theorem arensSorgenfreyCone_cardinality : #ArensSorgenfreyCone = 𝔠 :=
  cardinality (sum_le arens_le real_le)

/-- The cone blow-up over the sum of Arens's square and the Sorgenfrey line is metacompact. -/
theorem arensSorgenfreyCone_metacompactSpace : MetacompactSpace ArensSorgenfreyCone :=
  have := metacompactSpace_sorgenfreyLine
  ConeBlowUp.metacompactSpace_iff.mpr (metacompactSpace_sum_iff.mpr
    ⟨metacompactSpace_of_countable_of_t1Space, inferInstance⟩)

/-- The cone blow-up over the sum of Arens's square and the Sorgenfrey plane has cardinality `𝔠`.
-/
theorem arensSorgenfreyPlaneCone_cardinality : #ArensSorgenfreyPlaneCone = 𝔠 :=
  cardinality (sum_le arens_le real_prod_le)

/-- The cone blow-up over the sum of Arens's square and the Sorgenfrey plane is countably
metacompact. -/
theorem arensSorgenfreyPlaneCone_countablyMetacompactSpace :
    CountablyMetacompactSpace ArensSorgenfreyPlaneCone :=
  have : MetacompactSpace ArensSquare := metacompactSpace_of_countable_of_t1Space
  ConeBlowUp.countablyMetacompactSpace_iff.mpr (countablyMetacompactSpace_sum_iff.mpr
    ⟨inferInstance, SorgenfreyLine.countablyMetacompactSpace_prod⟩)

/-- The cone blow-up over the Sorgenfrey plane is countably metacompact. -/
theorem sorgenfreyPlaneCone_countablyMetacompactSpace :
    CountablyMetacompactSpace SorgenfreyPlaneCone :=
  ConeBlowUp.countablyMetacompactSpace_iff.mpr SorgenfreyLine.countablyMetacompactSpace_prod

/-- The cone blow-up over the Sorgenfrey plane is not countably paracompact. -/
theorem sorgenfreyPlaneCone_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace SorgenfreyPlaneCone :=
  ConeBlowUp.not_countablyParacompactSpace_of_not
    (not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le
      SorgenfreyLine.exists_closed_discrete_continuum_le_prod)

/-! ### Fibres with a Franklin–Rajagopalan space -/

/-- The cone blow-up over the sum of the initial Franklin–Rajagopalan space and the Sorgenfrey line
is countably metacompact. -/
theorem franklinSorgenfreyCone_countablyMetacompactSpace :
    CountablyMetacompactSpace FranklinSorgenfreyCone :=
  have := metacompactSpace_sorgenfreyLine
  ConeBlowUp.countablyMetacompactSpace_iff.mpr
    (countablyMetacompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩)

/-- The cone blow-up over the sum of a Franklin–Rajagopalan space and a compactification has
cardinality `𝔠`. -/
theorem franklinPlusCone_cardinality : #FranklinPlusCone = 𝔠 :=
  cardinality TowerCardinalityCases.plusCompactification.le

/-- The cone blow-up over the sum of a Franklin–Rajagopalan space and a compactification is
countably metacompact. -/
theorem franklinPlusCone_countablyMetacompactSpace :
    CountablyMetacompactSpace FranklinPlusCone :=
  ConeBlowUp.countablyMetacompactSpace_iff.mpr (countablyMetacompactSpace_sum_iff.mpr
    ⟨inferInstance, inferInstance⟩)

/-- The cone blow-up over the sum of a Franklin–Rajagopalan space and a compactification is not
completely normal. -/
theorem franklinPlusCone_not_completelyNormalSpace : ¬CompletelyNormalSpace FranklinPlusCone :=
  ConeBlowUp.not_completelyNormalSpace_of_not fun h ↦
    not_completelyNormalSpace_onePoint RationalSequence.not_normalSpace
      (completelyNormalSpace_sum_iff.mp h).2

/-- The cone blow-up over the square of the double arrow space is not completely normal. -/
theorem doubleArrowSquareCone_not_completelyNormalSpace :
    ¬CompletelyNormalSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_completelyNormalSpace_of_not
    OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace

end ConeBlowUpValues

end TopologyByExample
