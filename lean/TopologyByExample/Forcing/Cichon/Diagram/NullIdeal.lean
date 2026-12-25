/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Clopens
public import TopologyByExample.Forcing.Cichon.Diagram.NullCodes
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Data.Nat.Pairing

/-!
# Clopen limsup codes are cofinal in the null ideal

For every threshold k we cover the given null set with a sequence of small
clopens in the slots indexed by pairs (k,i). Take an open cover with the
budget of the first slot. Approximate the open set from inside, making the
error of one approximation small enough to pay for the next increment.
Every point is then hit arbitrarily late. The converse is Borel–Cantelli.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

namespace Cichon

open MeasureTheory Filter Set Topology Preparation Preparation.Random

/-- Actual set in Cantor space coded by a ground sequence. -/
def nullRegion (x : ℕ → ℕ) : Set Bits :=
  ⋂ N : ℕ, ⋃ n ≥ N, region (piece n (x n)).val

theorem mem_nullRegion {x : ℕ → ℕ} {y : Bits} :
    y ∈ nullRegion x ↔ ∀ N : ℕ, ∃ n ≥ N, y ∈ region (piece n (x n)).val := by
  simp only [nullRegion, mem_iInter, mem_iUnion, exists_prop]

/-- Every null code is sound, with no measurability assumption on the set
we want to cover. -/
theorem measure_nullRegion (x : ℕ → ℕ) : μ (nullRegion x) = 0 := by
  let R (n : ℕ) := region (piece n (x n)).val
  have he : nullRegion x = limsup R atTop := by rw [limsup_eq_iInf_iSup_of_nat]; rfl
  rw [he]
  apply measure_limsup_atTop_eq_zero
  have hm (n : ℕ) : μ (R n) ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ n) := by
    rw [← ofReal_measureReal, one_div]
    exact ENNReal.ofReal_le_ofReal (piece_bound _ _)
  refine ne_of_lt (lt_of_le_of_lt (tsum_le_tsum hm) ?_)
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => by positivity) summable_geometric_two]
  exact ENNReal.ofReal_lt_top

private theorem small_open {A : Set Bits} (ha : μ A = 0) (k : ℕ) :
    ∃ U ⊇ A, IsOpen U ∧ μ.real U ≤ (2⁻¹ : ℝ) ^ k := by
  obtain ⟨U, hs, hu, hm⟩ := A.exists_isOpen_lt_of_lt (μ := μ)
    (ENNReal.ofReal ((2⁻¹ : ℝ) ^ k)) (by rw [ha]; positivity)
  refine ⟨U, hs, hu, ?_⟩
  simpa only [measureReal_def, ENNReal.toReal_ofReal (by positivity : 0 ≤ (2⁻¹ : ℝ) ^ k)]
    using ENNReal.toReal_mono ENNReal.ofReal_ne_top hm.le

private theorem small_error {U : Set Bits} (hu : IsOpen U) (i k : ℕ) :
    ∃ m ≥ i, μ.real (U \ inside U m) ≤ (2⁻¹ : ℝ) ^ k := by
  let S (m : ℕ) := U \ inside U m
  have hzero : (⋂ m, S m) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx => ?_
    have hx' : x ∈ ⋃ n, inside U n := (iUnion_inside hu).symm ▸ (mem_iInter.mp hx 0).1
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx'
    exact (mem_iInter.mp hx m).2 hm
  have ht := tendsto_measure_iInter_atTop (μ := μ) (s := S)
    (fun m => (hu.measurableSet.diff (inside_clopen U m).isOpen.measurableSet).nullMeasurableSet)
    (fun _ _ h => sdiff_subset_sdiff_right (inside_mono U h)) ⟨0, measure_ne_top _ _⟩
  rw [hzero, measure_empty] at ht
  have hp : 0 < ENNReal.ofReal ((2⁻¹ : ℝ) ^ k) := by positivity
  obtain ⟨m, hm, hb⟩ := ((eventually_ge_atTop i).and (ht.eventually (gt_mem_nhds hp))).exists
  refine ⟨m, hm, ?_⟩
  rw [measureReal_def, ← ENNReal.toReal_ofReal (by positivity : 0 ≤ (2⁻¹ : ℝ) ^ k)]
  exact ENNReal.toReal_mono ENNReal.ofReal_ne_top hb.le

/-- A null set can be covered using any prescribed sequence of positive
dyadic budgets, however fast they decrease. -/
theorem cover_by_pieces {A : Set Bits} (ha : μ A = 0) (p : ℕ → ℕ) :
    ∃ f : ℕ → ℕ, ∀ y ∈ A, ∃ i, y ∈ region (piece (p i) (f i)).val := by
  obtain ⟨U, hs, hu, hm⟩ := small_open ha (p 0)
  choose m hlarge herror using fun i => small_error hu i (p (i + 1))
  let D : ℕ → Set Bits
    | 0 => inside U (m 0)
    | i + 1 => inside U (m (i + 1)) \ inside U (m i)
  have hd (i : ℕ) : IsClopen (D i) ∧ μ.real (D i) ≤ (2⁻¹ : ℝ) ^ p i := by
    cases i with
    | zero => exact ⟨inside_clopen _ _, (measureReal_mono (inside_subset U _)).trans hm⟩
    | succ i =>
      exact ⟨(inside_clopen _ _).diff (inside_clopen _ _),
        (measureReal_mono (sdiff_subset_sdiff_left (inside_subset U _))).trans (herror i)⟩
  choose f hf using fun i => exists_piece _ _ (hd i).1 (hd i).2
  refine ⟨f, fun y hy => ?_⟩
  have hy' : y ∈ ⋃ n, inside U n := by rw [iUnion_inside hu]; exact hs hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
  have he : ∃ i, y ∈ inside U (m i) := ⟨n, inside_mono U (hlarge n) hn⟩
  classical
  refine ⟨Nat.find he, ?_⟩
  rw [hf]
  have hx := Nat.find_spec he
  generalize heq : Nat.find he = j at hx ⊢
  cases j with
  | zero => exact hx
  | succ j => exact ⟨hx, Nat.find_min he (show j < Nat.find he by omega)⟩

/-- The null ideal on Cantor space, including all nonmeasurable subsets, is
the downward closure of the family of clopen limsups. -/
theorem measure_zero_iff_nullRegion (A : Set Bits) :
    μ A = 0 ↔ ∃ x, A ⊆ nullRegion x := by
  constructor
  · intro ha
    choose f hf using fun k => cover_by_pieces ha (Nat.pair k)
    let x (n : ℕ) := f n.unpair.1 n.unpair.2
    refine ⟨x, fun y hy => mem_nullRegion.mpr fun k => ?_⟩
    obtain ⟨i, hi⟩ := hf k y hy
    exact ⟨Nat.pair k i, Nat.left_le_pair _ _, by simpa only [x, Nat.unpair_pair] using hi⟩
  · rintro ⟨x, hx⟩
    exact measure_mono_null hx (measure_nullRegion x)

end Cichon

end TopologyByExample.Forcing
