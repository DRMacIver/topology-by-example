/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeWitnesses
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
import Mathlib.Tactic.TypeStar

/-!
# Cone blow-ups of the planar Lipham space with sums of fibres

Cone blow-ups `ConeBlowUp Planar planarPoint (D ⊕ E)` whose fibre is a topological sum with the
Arens square as one summand.

## Main results

* `ArensPlane.IsArensSet.not_regularSpace_of_mid`: in an Arens-type subspace whose points on the
  line `x = 1/2` have dense heights, no open set containing such a point is regular, since
  every horizontal strip around a point of the line crosses every square around a nearby ordinary
  point.
* `LiphamConeSums.arensSquare_exists_not_metrizableSpace`: some point of the Arens square has no
  metrizable open neighbourhood.
* `LiphamConeSums.ArensNatPowerCone` (row `100000100000?100000`),
  `LiphamConeSums.ArensSorgenfreyCone` (row `100001100010?100000`) and
  `LiphamConeSums.ArensSorgenfreyPlaneCone` (row `100001100000?100000`).
* `LiphamConeSums.FranklinSorgenfreyCone`: fibre the initial Franklin–Rajagopalan space plus the
  Sorgenfrey line, row `111101100000?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace ArensPlane.IsArensSet

variable {A : Set ArensPlane}

/-- In an Arens-type subspace whose points on the line `x = 1/2` have dense heights, no open set
containing a point of that line is regular: the closure of every neighbourhood of a nearby
ordinary point picks up points of the line, which ordinary neighbourhoods miss. -/
theorem not_regularSpace_of_mid (hA : IsArensSet A)
    (hmid : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → ∃ m ∈ A, m.x = 1 / 2 ∧ a < m.y ∧ m.y < b)
    (m : A) (hmx : m.val.x = 1 / 2) (hm0 : 0 < m.val.y) (hm1 : m.val.y < 1)
    {V : Set A} (hV : IsOpen V) (hmV : m ∈ V) : ¬RegularSpace V := by
  intro _
  obtain ⟨ε, hε, hεV⟩ := (hasBasis_nhds_sub m).mem_iff.1 (hV.mem_nhds hmV)
  rw [basic_mid hm0.ne' hmx] at hεV
  set η := min (ε / 2) (min m.val.y (1 - m.val.y)) with hη
  have hη0 : 0 < η := lt_min (half_pos hε) (lt_min hm0 (by linarith))
  have hηε : η ≤ ε / 2 := min_le_left _ _
  have hηm : η ≤ m.val.y := (min_le_right _ _).trans (min_le_left _ _)
  have hη1 : η ≤ 1 - m.val.y := (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨z, hzA, hz1, hz2, hz3, hz4, hzx⟩ := hA.dense (3 / 8) (5 / 8) (m.val.y - η / 2)
    (m.val.y + η / 2) (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
    (by linarith)
  have hz0 : 0 < z.y := by linarith
  have hzV : (⟨z, hzA⟩ : A) ∈ V := hεV ⟨by linarith, by linarith, hz0.ne',
    abs_lt.2 ⟨by linarith, by linarith⟩⟩
  let zz : V := ⟨⟨z, hzA⟩, hzV⟩
  have hN : {w : V | w.val.val ∈ basic z 1} ∈ 𝓝 zz :=
    ((isOpen_basic z one_pos).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)).mem_nhds (mem_basic_self z one_pos)
  obtain ⟨C, ⟨hCn, hCc⟩, hCN⟩ := (closed_nhds_basis zz).mem_iff.1 hN
  have hC' : ((↑) : V → A) '' C ∈ 𝓝 (⟨z, hzA⟩ : A) := by
    rw [← hV.isOpenEmbedding_subtypeVal.map_nhds_eq zz]
    exact image_mem_map hCn
  obtain ⟨δ, hδ, hδC⟩ := (hasBasis_nhds_sub _).mem_iff.1 hC'
  set θ := min δ (ε / 4) with hθ
  have hθ0 : 0 < θ := lt_min hδ (by linarith)
  have hθδ : θ ≤ δ := min_le_left _ _
  have hθε : θ ≤ ε / 4 := min_le_right _ _
  obtain ⟨m', hm'A, hm'x, hm'1, hm'2⟩ := hmid (max 0 (z.y - θ)) (min 1 (z.y + θ))
    (le_max_left _ _) (max_lt (lt_min one_pos (by linarith)) (lt_min (by linarith) (by linarith)))
    (min_le_left _ _)
  have hm'0 : 0 < m'.y := (le_max_left _ _).trans_lt hm'1
  have hm'lo : z.y - θ < m'.y := (le_max_right _ _).trans_lt hm'1
  have hm'hi : m'.y < z.y + θ := hm'2.trans_le (min_le_right _ _)
  have hm'u : m'.y < 1 := hm'2.trans_le (min_le_left _ _)
  have hm'V : (⟨m', hm'A⟩ : A) ∈ V := hεV ⟨by rw [hm'x]; norm_num, by rw [hm'x]; norm_num,
    hm'0.ne', abs_lt.2 ⟨by linarith, by linarith⟩⟩
  have hcl : (⟨m', hm'A⟩ : A) ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic z δ) :=
    hA.mid_mem_closure_basic_ord ⟨m', hm'A⟩ hm'x hm'0 hm'u hz0 hzx (by linarith) (by linarith)
      (abs_lt.2 ⟨by linarith, by linarith⟩)
  have hmem : (⟨⟨m', hm'A⟩, hm'V⟩ : V) ∈ closure C := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact closure_mono hδC hcl
  have hmN : m' ∈ basic z 1 := hCN (hCc.closure_eq ▸ hmem)
  rw [basic_ord hz0.ne' hzx] at hmN
  exact hmN.2.2.2 hm'x

end ArensPlane.IsArensSet

namespace LiphamConeSums

open MetricZFC LiphamDoubled SorgenfreyLine LiphamCone

/-! ### The Arens square -/

theorem arensSet_exists_mid {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ m ∈ arensSet, m.x = 1 / 2 ∧ a < m.y ∧ m.y < b := by
  have hs : (0 : ℝ) < √2 := by positivity
  obtain ⟨r, h1, h2⟩ := exists_rat_btwn (div_lt_div_of_pos_right hab hs)
  have h1' : a < r * √2 := by rwa [div_lt_iff₀ hs] at h1
  have h2' : r * √2 < b := by rwa [lt_div_iff₀ hs] at h2
  exact ⟨ArensPlane.mk (1 / 2) (r * √2), .inr (.inr (.inr ⟨r, rfl, by linarith, by linarith⟩)),
    rfl, h1', h2'⟩

/-- Some point of the Arens square, on the line `x = 1/2`, has no metrizable (indeed no
regular) open neighbourhood. -/
theorem arensSquare_exists_not_metrizableSpace :
    ∃ m : ArensSquare, ∀ V : Set ArensSquare, IsOpen V → m ∈ V → ¬MetrizableSpace V := by
  obtain ⟨m, hmA, hmx, hm0, hm1⟩ := arensSet_exists_mid (a := 0) (b := 1) le_rfl one_pos le_rfl
  refine ⟨⟨m, hmA⟩, fun V hV hmV _ ↦ ?_⟩
  let := metrizableSpaceMetric V
  have hreg : RegularSpace V := inferInstance
  exact ArensSquare.isArensSet.not_regularSpace_of_mid
    (fun _ _ ha hab hb ↦ arensSet_exists_mid ha hab hb) ⟨m, hmA⟩ hmx hm0 hm1 hV hmV hreg

theorem arensSquare_not_regularSpace : ¬RegularSpace ArensSquare := fun _ ↦
  ArensSquare.not_t25Space inferInstance

/-! ### Sums -/

section Sum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem sum_inl_not_metrizableSpace {x : X}
    (hx : ∀ V : Set X, IsOpen V → x ∈ V → ¬MetrizableSpace V) (V : Set (X ⊕ Y))
    (hV : IsOpen V) (hxV : Sum.inl x ∈ V) : ¬MetrizableSpace V := fun _ ↦
  hx (Sum.inl ⁻¹' V) (hV.preimage continuous_inl) hxV
    ((V.restrictPreimage_isEmbedding
      (IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y))).metrizableSpace)

theorem sum_inr_not_metrizableSpace {y : Y}
    (hy : ∀ V : Set Y, IsOpen V → y ∈ V → ¬MetrizableSpace V) (V : Set (X ⊕ Y))
    (hV : IsOpen V) (hyV : Sum.inr y ∈ V) : ¬MetrizableSpace V := fun _ ↦
  hy (Sum.inr ⁻¹' V) (hV.preimage continuous_inr) hyV
    ((V.restrictPreimage_isEmbedding
      (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y))).metrizableSpace)

theorem not_regularSpace_sum_of_left (h : ¬RegularSpace X) : ¬RegularSpace (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isInducing.regularSpace

theorem not_firstCountableTopology_sum_of_right (h : ¬FirstCountableTopology Y) :
    ¬FirstCountableTopology (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).firstCountableTopology

theorem not_secondCountableTopology_sum_of_right (h : ¬SecondCountableTopology Y) :
    ¬SecondCountableTopology (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).secondCountableTopology

theorem not_lindelofSpace_sum_of_right (h : ¬LindelofSpace Y) : ¬LindelofSpace (X ⊕ Y) :=
  fun _ ↦ h ⟨by
    simpa using (IsClosedEmbedding.inr : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y))
      |>.isLindelof_preimage (isLindelof_univ (X := X ⊕ Y))⟩

end Sum

theorem natPower_not_lindelofSpace : ¬LindelofSpace NaturalsContinuumPower := fun _ ↦
  NaturalsContinuumPower.not_normalSpace inferInstance

attribute [local instance] NaturalsContinuumPower.separableSpace

/-! ### The witnesses -/

attribute [local instance] planar_infinite

/-! Shared values of the cone blow-ups of the planar space below. -/

section Common

variable {D : Type} [TopologicalSpace D] [Nonempty D] [SeparableSpace D]

theorem biconnectedSpace' [TotallyDisconnectedSpace D] :
    BiconnectedSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.biconnectedSpace planar_isPreconnected_compl_singleton planarPoint_notMem
    planar_coreIntersection

theorem not_regularSpace' (h : ¬RegularSpace D) :
    ¬RegularSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.not_regularSpace_of_not h

end Common

/-- The cone blow-up of the planar space with fibre the Arens square plus `ℕ ^ 𝔠`
(`NaturalsContinuumPower`). -/
abbrev ArensNatPowerCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ NaturalsContinuumPower)

namespace ArensNatPowerCone

theorem nontrivial : Nontrivial ArensNatPowerCone := inferInstance

theorem t1Space : T1Space ArensNatPowerCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensNatPowerCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensNatPowerCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensNatPowerCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensNatPowerCone :=
  not_regularSpace' (not_regularSpace_sum_of_left arensSquare_not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology ArensNatPowerCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (not_firstCountableTopology_sum_of_right NaturalsContinuumPower.not_firstCountableTopology)

theorem separableSpace : SeparableSpace ArensNatPowerCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensNatPowerCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ArensNatPowerCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace ArensNatPowerCone :=
  ConeBlowUp.not_lindelofSpace_of_not (not_lindelofSpace_sum_of_right natPower_not_lindelofSpace)

theorem not_paracompactSpace : ¬ParacompactSpace ArensNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensNatPowerCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensNatPowerCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensNatPowerCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensNatPowerCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensNatPowerCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensNatPowerCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensNatPowerCone

/-- The cone blow-up of the planar space with fibre the Arens square plus the Sorgenfrey line. -/
abbrev ArensSorgenfreyCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ ℝₗ)

namespace ArensSorgenfreyCone

theorem nontrivial : Nontrivial ArensSorgenfreyCone := inferInstance

theorem t1Space : T1Space ArensSorgenfreyCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensSorgenfreyCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensSorgenfreyCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensSorgenfreyCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensSorgenfreyCone :=
  not_regularSpace' (not_regularSpace_sum_of_left arensSquare_not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensSorgenfreyCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology ArensSorgenfreyCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace ArensSorgenfreyCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensSorgenfreyCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right SorgenfreyLine.not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ArensSorgenfreyCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem lindelofSpace : LindelofSpace ArensSorgenfreyCone :=
  have := lindelofSpace_sum_iff.2 ⟨(inferInstance : LindelofSpace ArensSquare),
    (inferInstance : LindelofSpace ℝₗ)⟩
  ConeBlowUp.lindelofSpace

theorem not_paracompactSpace : ¬ParacompactSpace ArensSorgenfreyCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensSorgenfreyCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensSorgenfreyCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensSorgenfreyCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensSorgenfreyCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensSorgenfreyCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensSorgenfreyCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensSorgenfreyCone

/-- The cone blow-up of the planar space with fibre the Arens square plus the Sorgenfrey
plane. -/
abbrev ArensSorgenfreyPlaneCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ (ℝₗ × ℝₗ))

namespace ArensSorgenfreyPlaneCone

theorem nontrivial : Nontrivial ArensSorgenfreyPlaneCone := inferInstance

theorem t1Space : T1Space ArensSorgenfreyPlaneCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensSorgenfreyPlaneCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensSorgenfreyPlaneCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensSorgenfreyPlaneCone :=
  not_regularSpace' (not_regularSpace_sum_of_left arensSquare_not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensSorgenfreyPlaneCone :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology ArensSorgenfreyPlaneCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace ArensSorgenfreyPlaneCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right sorgenfreyPlane_not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace ArensSorgenfreyPlaneCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_lindelofSpace_of_not
    (not_lindelofSpace_sum_of_right SorgenfreyLine.not_lindelofSpace_prod)

theorem not_paracompactSpace : ¬ParacompactSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensSorgenfreyPlaneCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensSorgenfreyPlaneCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensSorgenfreyPlaneCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensSorgenfreyPlaneCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensSorgenfreyPlaneCone := by
  obtain ⟨m, hm⟩ := arensSquare_exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensSorgenfreyPlaneCone

/-- The cone blow-up of the planar space with fibre the initial Franklin–Rajagopalan space plus
the Sorgenfrey line. -/
abbrev FranklinSorgenfreyCone :=
  ConeBlowUp Planar planarPoint (FranklinRajagopalanInitial ⊕ ℝₗ)

namespace FranklinSorgenfreyCone

theorem franklin_not_paracompactSpace : ¬ParacompactSpace FranklinRajagopalanInitial := fun _ ↦
  FranklinRajagopalanInitial.not_fullyT4Space fullyT4Space_of_normalSpace_of_paracompactSpace

theorem nontrivial : Nontrivial FranklinSorgenfreyCone := inferInstance

theorem t1Space : T1Space FranklinSorgenfreyCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace FranklinSorgenfreyCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint FranklinSorgenfreyCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space FranklinSorgenfreyCone := inferInstance

theorem regularSpace : RegularSpace FranklinSorgenfreyCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace FranklinSorgenfreyCone := inferInstance

theorem normalSpace : NormalSpace FranklinSorgenfreyCone := inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_perfectlyNormalSpace_of_not fun _ ↦
    FranklinRajagopalanInitial.not_perfectlyNormalSpace
      ((IsEmbedding.inl : IsEmbedding (Sum.inl : FranklinRajagopalanInitial → _ ⊕ ℝₗ))
        |>.isInducing.perfectlyNormalSpace)

theorem firstCountableTopology : FirstCountableTopology FranklinSorgenfreyCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace FranklinSorgenfreyCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology FranklinSorgenfreyCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right SorgenfreyLine.not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace FranklinSorgenfreyCone := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace FranklinSorgenfreyCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_lindelofSpace_of_not fun h ↦
    FranklinRajagopalanInitial.not_lindelofSpace (lindelofSpace_sum_iff.1 h).1

theorem not_paracompactSpace : ¬ParacompactSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_paracompactSpace_of_not fun _ ↦ franklin_not_paracompactSpace
    ((IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : FranklinRajagopalanInitial → _ ⊕ ℝₗ))
      |>.paracompactSpace)

theorem hasCountableDispersionSet : HasCountableDispersionSet FranklinSorgenfreyCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace FranklinSorgenfreyCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace FranklinSorgenfreyCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_homogeneousSpace (d := Sum.inr (0 : ℝₗ))
    (sum_inr_not_metrizableSpace fun _ hV h0 ↦
      LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := Sum.inr (0 : ℝₗ))
    (sum_inr_not_metrizableSpace fun _ hV h0 ↦
      LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0)

end FranklinSorgenfreyCone

end LiphamConeSums

end TopologyByExample
