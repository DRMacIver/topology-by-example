/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Monitoring

/-!
# Making row probabilities tend to zero

On each row exclude hits on the monitoring test starting at a
specified index. Only a finite part of the test is consulted in
each column, so all the resulting events remain clopen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

variable {D : Set (Set ℕ)} {U : Label → Set Stream} {g : ℕ → ℕ} {T : Test D}

/-- Exclude the label at test entries from the chosen index up to the column. -/
def restricted (T : Test D) (U : Label → Set Stream) (g : ℕ → ℕ) (p : Label) :=
  U p ∩ mask U p.1 (T.t '' Ico (g p.1) p.2.1)

theorem coded_restricted (hD : ArithClosed D) (hu : Coded D U) (hg : Ar D (Graph g)) :
    Coded D (restricted T U g) := by
  refine Coded.mask hD hu (r := Prod.fst) (d := Prod.snd) .fst .snd
    (F := fun p : Label ↦ T.t '' Ico (g p.1) p.2.1)
    (fun p ↦ (finite_Ico _ _).image _) ?_
  have ha : Ar D fun p : Label × ℕ × ℕ ↦ ∃ i l, Graph g (p.1.1, l) ∧
      l ≤ i ∧ i < p.1.2.1 ∧ Graph T.t (i, p.2) := by arith hD [T.old, hg]
  exact ha.of_iff fun p ↦ by simp [mem_image, Graph, and_assoc]

theorem even_restricted (he : ∀ p, EvenEvent (U p)) (p : Label) :
    EvenEvent (restricted T U g p) := by
  intro y z h
  simp only [restricted, mem_inter_iff, mask, mem_ofPred_eq, he _ y z h]

private theorem eventually_on_test (hu : Coded D U) (T : Test D) (r l k : ℕ) :
    ∃ N, ∀ᶠ i in atTop, bits (U (r, T.t i) ∩ mask U r (T.t '' Ico l N)) ≤ 2⁻¹ ^ k := by
  let L (i : ℕ) := mask U r (T.t '' Ico l i)
  have hanti : Antitone L := fun i j hij _ hx d hd ↦
    hx d ((image_mono (Ico_subset_Ico_right hij)) hd)
  have hfin : (⨅ i, bits (L i)) ≠ ∞ := ne_top_of_le_ne_top (measure_ne_top bits (L 0))
    (iInf_le (fun i ↦ bits (L i)) 0)
  have hlt := ENNReal.lt_add_right hfin (pow_ne_zero k (by simp : (2⁻¹ : ℝ≥0∞) ≠ 0))
  obtain ⟨N, hN⟩ := iInf_lt_iff.mp hlt
  refine ⟨N, ?_⟩
  filter_upwards [eventually_ge_atTop l, eventually_ge_atTop N] with i hi hn
  have sub : U (r, T.t i) ∩ L N ⊆ L N \ L (i + 1) := by
    rintro y ⟨hy, hy'⟩
    exact ⟨hy', fun h ↦ h (T.t i) (mem_image_of_mem _ ⟨hi, lt_add_one _⟩) hy⟩
  refine (measure_mono sub).trans ?_
  rw [measure_sdiff (hanti (hn.trans (Nat.le_succ _))) (mask_measurable hu _ _).nullMeasurableSet
    (measure_ne_top _ _), tsub_le_iff_right, add_comm]
  exact hN.le.trans (add_le_add_left (iInf_le (fun j ↦ bits (L j)) (i + 1)) _)

theorem small_restricted (hu : Coded D U) (ht : Monitors T U) (g : ℕ → ℕ) (r : ℕ) :
    Small (fun d ↦ restricted T U g (r, d)) := by
  intro k
  obtain ⟨N, hN⟩ := eventually_on_test hu T r (g r) k
  let A := T.t '' Ico (g r) N
  have hA : A.Finite := (finite_Ico _ _).image _
  let a : Request := (r, hA.toFinset.toList, k)
  have he (p) : ¬heavy U a p ↔ bits (U (r, p) ∩ mask U r A) ≤ 2⁻¹ ^ k := by
    simp [heavy, a]
  have h := ht a (hN.mono fun i hi ↦ (he _).mpr hi)
  filter_upwards [h, eventually_ge_atTop N] with n hn hn'
  filter_upwards [hn] with m hm
  refine (measure_mono ?_).trans ((he _).mp hm)
  exact fun _ hx ↦ ⟨hx.1, fun d hd ↦ hx.2 d
    ((image_mono (Ico_subset_Ico_right hn')) hd)⟩

end TopologyByExample.Alpha.Transversal.Readings
