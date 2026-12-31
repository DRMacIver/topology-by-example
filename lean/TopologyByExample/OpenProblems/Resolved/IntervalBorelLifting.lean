/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.BorelLifting
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.MeasureTheory.Function.Floor

/-!
# Transfer of Borel liftings between the line and the interval

To restrict a lifting, redirect the exceptional points outside the lifted
interval to a single point of that representative. In the other direction
lift on each unit interval separately and use half-open cells to paste
the representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set MeasureTheory Filter

namespace TopologyByExample.OpenProblems.Resolved.IntervalBorelLifting

open PearlTopologyProceedings2 PorterWoodsMonkSetTheory BorelLifting

private abbrev D : Set ℝ := Icc 0 1

private lemma line_null {A B : Set ℝ} :
    PearlTopologyProceedings2.IsLebesgueNull ((A \ B) ∪ (B \ A)) ↔ A =ᵐ[volume] B := by
  rw [isLebesgueNull_iff, ← measure_symmDiff_eq_zero_iff, symmDiff_def]

private lemma unit_null {A B : Set ℝ} :
    IsLebesgueNullReal (symmDiff A B) ↔ A =ᵐ[volume] B :=
  (Solutions.TbeOp1003.isElemNull_iff_volume_eq_zero _).trans measure_symmDiff_eq_zero_iff

private lemma borel {A : Set ℝ} :
    PorterWoodsMonkSetTheory.IsBorelSet A ↔ MeasurableSet A :=
  mem_realBorelSets_iff

private lemma restrict_lift (h : ¬ OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra) :
    MartinsAxiomNotCHImpliesUnitIntervalBorelLifting := by
  classical
  unfold OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra at h
  simp only [not_not, mem_realBorelSets_iff, line_null] at h
  obtain ⟨L, hm, ha, he, h0, -, hc, hi⟩ := h
  have hd : MeasurableSet D := measurableSet_Icc
  obtain ⟨p, hp⟩ : (L D).Nonempty := by
    by_contra! hn
    have hd0 := measure_congr (ha D hd)
    rw [hn, measure_empty, Real.volume_Icc] at hd0
    norm_num at hd0
  let r := (L D).piecewise id (fun _ ↦ p)
  have hr (x : ℝ) : r x ∈ L D := by
    by_cases hx : x ∈ L D
    · simp [r, hx]
    · simpa [r, hx] using hp
  have hmr : Measurable r := measurable_id.piecewise (hm D hd) measurable_const
  unfold MartinsAxiomNotCHImpliesUnitIntervalBorelLifting
  simp only [borel, unit_null]
  refine ⟨fun A ↦ (r ⁻¹' L (A ∩ D)) ∩ D, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals dsimp only
  · intro A hA
    refine ⟨((hm _ (hA.inter hd)).preimage hmr).inter hd, eventuallyEqSet_iff.mpr ?_⟩
    filter_upwards [eventuallyEqSet_iff.mp (ha D hd),
      eventuallyEqSet_iff.mp (ha _ (hA.inter hd))] with x h1 h2
    by_cases hx : x ∈ D
    · simp [r, h1.mpr hx, h2, hx]
    · simp [hx]
  · simp [h0]
  · change r ⁻¹' L (D ∩ D) ∩ D = D
    rw [inter_self]
    exact inter_eq_self_of_subset_right fun x _ ↦ hr x
  · intro A B hA hB hab
    rw [he _ (hA.inter hd) _ (hB.inter hd) hab]
  · intro A B hA hB
    rw [show A ∩ B ∩ D = A ∩ D ∩ (B ∩ D) by
          ext
          simp only [mem_inter_iff]
          tauto,
      hi _ (hA.inter hd) _ (hB.inter hd), preimage_inter]
    ext
    simp only [mem_inter_iff, mem_preimage]
    tauto
  · intro A hA
    change r ⁻¹' L ((D \ A) ∩ D) ∩ D = D \ (r ⁻¹' L (A ∩ D) ∩ D)
    rw [show (D \ A) ∩ D = D ∩ (A ∩ D)ᶜ by
          ext
          simp only [Set.mem_sdiff, mem_inter_iff, mem_compl_iff]
          tauto,
      hi _ hd _ (hA.inter hd).compl, hc _ (hA.inter hd)]
    ext x
    simp only [mem_inter_iff, mem_preimage, hr, Set.mem_sdiff, mem_compl_iff]
    tauto

private lemma extend_lift (h : MartinsAxiomNotCHImpliesUnitIntervalBorelLifting) :
    ¬ OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra := by
  unfold MartinsAxiomNotCHImpliesUnitIntervalBorelLifting at h
  simp only [borel, unit_null] at h
  obtain ⟨L, hm, h0, ht, he, hi, hc⟩ := h
  let F (n : ℤ) (A : Set ℝ) := (fun x : ℝ ↦ x + n) ⁻¹' A
  have hf (n : ℤ) {A : Set ℝ} (hA : MeasurableSet A) : MeasurableSet (F n A) :=
    hA.preimage (measurable_id.add measurable_const)
  let T (A : Set ℝ) := {x : ℝ | x - ⌊x⌋ ∈ L (F ⌊x⌋ A)}
  have hD (x : ℝ) : x - ⌊x⌋ ∈ D :=
    ⟨sub_nonneg.mpr (Int.floor_le x), sub_le_iff_le_add'.mpr (Int.lt_floor_add_one x).le⟩
  have hmeas (A : Set ℝ) (hA : MeasurableSet A) : MeasurableSet (T A) := by
    have hh : T A = ⋃ n : ℤ, (Int.floor ⁻¹' {n}) ∩
        ((fun x : ℝ ↦ x - n) ⁻¹' L (F n A)) := by
      ext x
      simp only [T, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_preimage,
        mem_singleton_iff, exists_eq_left']
    rw [hh]
    exact MeasurableSet.iUnion fun n ↦
      ((measurableSet_singleton n).preimage Int.measurable_floor).inter
        ((hm _ (hf n hA)).1.preimage (measurable_id.sub measurable_const))
  unfold OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra
  simp only [not_not, mem_realBorelSets_iff, line_null]
  refine ⟨T, hmeas, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro A hA
    have htrans (n : ℤ) : ∀ᵐ x : ℝ ∂volume, x - n ∈ D →
        (x - n ∈ L (F n A) ↔ x ∈ A) := by
      have h := (quasiMeasurePreserving_add_right volume (-(n : ℝ))).tendsto_ae.eventually
        (eventuallyEqSet_iff.mp (hm _ (hf n hA)).2)
      filter_upwards [h] with x hx hd
      simpa only [mem_inter_iff, ← sub_eq_add_neg, hd, and_true, F, mem_preimage,
        sub_add_cancel] using hx
    refine eventuallyEqSet_iff.mpr ?_
    filter_upwards [ae_all_iff.mpr htrans] with x hx
    exact hx ⌊x⌋ (hD x)
  · intro A hA B hB hab
    have hh (n : ℤ) : L (F n A) = L (F n B) :=
      he _ _ (hf n hA) (hf n hB)
        (ae_eq_set_inter (eventuallyEqSet_iff.mpr
          ((quasiMeasurePreserving_add_right volume (n : ℝ)).tendsto_ae.eventually
            (eventuallyEqSet_iff.mp hab))) .rfl)
    ext x
    simp only [T, mem_ofPred_eq, hh]
  · ext x
    simp [T, F, h0]
  · have htop : L univ = D := by
      rw [he _ D .univ measurableSet_Icc (by simp [D]), ht]
    ext x
    simp only [T, F, preimage_univ, mem_ofPred_eq, htop, hD, mem_univ]
  · intro A hA
    have hh (n : ℤ) : L (F n Aᶜ) = D \ L (F n A) := by
      rw [he _ (D \ F n A) (hf n hA.compl) (measurableSet_Icc.diff (hf n hA)) ?_,
        hc _ (hf n hA)]
      refine eventuallyEqSet_iff.mpr (.of_forall fun x ↦ ?_)
      simp only [F, mem_preimage, D, mem_inter_iff, Set.mem_sdiff, mem_compl_iff]
      tauto
    ext x
    simp only [T, mem_ofPred_eq, mem_compl_iff, hh, Set.mem_sdiff, hD, true_and]
  · intro A hA B hB
    have hh (n : ℤ) : L (F n (A ∩ B)) = L (F n A) ∩ L (F n B) :=
      hi _ _ (hf n hA) (hf n hB)
    ext x
    simp only [T, mem_ofPred_eq, hh, mem_inter_iff]

/-- The plain interval and line questions ask for opposite conclusions. -/
public theorem op1985_iff_not_op0994 :
    MartinsAxiomNotCHImpliesUnitIntervalBorelLifting ↔
      ¬ OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra :=
  ⟨extend_lift, restrict_lift⟩

end TopologyByExample.OpenProblems.Resolved.IntervalBorelLifting
