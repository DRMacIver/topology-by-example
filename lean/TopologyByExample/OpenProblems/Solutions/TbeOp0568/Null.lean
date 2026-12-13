/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Codes
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Null sets and equivalence of measure codes

Every open set splits into its minimal cylinders. We pad this decomposition
with cylinders of arbitrarily small total cost to obtain covers indexed by ℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- A minimal cylinder contained in an open set. -/
def firstInside (U : Set (ℕ → Bool)) (s : List Bool) : Prop :=
  cell s ⊆ U ∧ ∀ x ∈ cell s, ∀ k < s.length, ¬ PiNat.cylinder x k ⊆ U

theorem firstInside_exists {U : Set (ℕ → Bool)} (hU : IsOpen U) {x} (hx : x ∈ U) :
    ∃ s, firstInside U s ∧ x ∈ cell s := by
  classical
  have h : ∃ k, PiNat.cylinder x k ⊆ U := by
    obtain ⟨_, ⟨y, k, rfl⟩, hy, hk⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ => Bool)).exists_subset_of_mem_open hx hU
    exact ⟨k, (PiNat.mem_cylinder_iff_eq.mp hy).symm ▸ hk⟩
  refine ⟨word (Nat.find h) x, ?_, by rw [cell_word]; exact PiNat.self_mem_cylinder _ _⟩
  rw [firstInside, cell_word, word_length]
  refine ⟨Nat.find_spec h, fun y hy k hk => ?_⟩
  rw [PiNat.mem_cylinder_iff_eq.mp (PiNat.cylinder_anti x hk.le hy)]
  exact Nat.find_min h hk

theorem firstInside_disjoint {U : Set (ℕ → Bool)} {s t : List Bool}
    (hs : firstInside U s) (ht : firstInside U t) (hst : s ≠ t) :
    Disjoint (cell s) (cell t) := by
  refine disjoint_left.mpr fun x hx hy => ?_
  rcases lt_trichotomy s.length t.length with h | h | h
  · exact ht.2 x hy _ h ((cell_eq hx) ▸ hs.1)
  · apply hst
    exact (mem_cell.mp hx).symm.trans ((congrArg (fun n => word n x) h).trans (mem_cell.mp hy))
  · exact hs.2 x hx _ h ((cell_eq hy) ▸ ht.1)

variable (μ : CantorProbMeasure)

private theorem cheap (r : ℝ) (hr : 0 < r) : ∃ s, μ.val s ≤ r := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hr (show (1 / 2 : ℝ) < 1 by norm_num)
  suffices ∃ s, μ.val s ≤ (1 / 2 : ℝ) ^ k from
    this.imp fun _ h => h.trans hk.le
  clear hk
  induction k with
  | zero => exact ⟨[], by rw [μ.property.2.1, pow_zero]⟩
  | succ k ih =>
    obtain ⟨s, hs⟩ := ih
    rw [pow_succ]
    by_cases h : μ.val (s ++ [false]) ≤ (1 / 2 : ℝ) ^ k * (1 / 2)
    · exact ⟨_, h⟩
    · exact ⟨s ++ [true], by linarith [μ.property.2.2 s]⟩

private theorem cheap_cover {U : Set (ℕ → Bool)} (hU : IsOpen U) {ε : ℝ} (hε : 0 < ε)
    (hμ : coded μ U < ENNReal.ofReal (ε / 2)) :
    ∃ s : ℕ → List Bool, U ⊆ ⋃ n, cell (s n) ∧
      (∑' n, ENNReal.ofReal (μ.val (s n))) < ENNReal.ofReal ε := by
  classical
  let := Denumerable.ofEncodableOfInfinite (List Bool)
  let e := (Denumerable.eqv (List Bool)).symm
  obtain ⟨δ, hd, hb⟩ := ENNReal.exists_pos_sum_of_countable
    (show ENNReal.ofReal (ε / 2) ≠ 0 by positivity) ℕ
  choose a ha using fun i => cheap μ (δ i) (hd i)
  let s := fun i => if firstInside U (e i) then e i else a i
  let V := fun i => if firstInside U (e i) then cell (e i) else ∅
  have hm (i) : MeasurableSet (V i) := by
    unfold V
    split
    · exact cell_measurable _
    · exact MeasurableSet.empty
  have hv : Pairwise (Disjoint on V) := by
    intro i j hij
    change Disjoint (V i) (V j)
    by_cases hi : firstInside U (e i)
    · by_cases hj : firstInside U (e j)
      · simpa [V, hi, hj] using firstInside_disjoint hi hj (e.injective.ne hij)
      · simp [V, hj]
    · simp [V, hi]
  have hu : (⋃ i, V i) ⊆ U := by
    refine iUnion_subset fun i => ?_
    unfold V
    split
    · rename_i h
      exact h.1
    · exact empty_subset U
  refine ⟨s, ?_, ?_⟩
  · intro x hx
    obtain ⟨t, ht, hy⟩ := firstInside_exists hU hx
    obtain ⟨i, rfl⟩ := e.surjective t
    exact mem_iUnion.mpr ⟨i, by simpa [s, ht] using hy⟩
  · calc
      _ ≤ ∑' n, (coded μ (V n) + (δ n : ℝ≥0∞)) := by
        refine tsum_le_tsum fun n => ?_
        by_cases hn : firstInside U (e n)
        · simp [s, V, hn, coded_cell]
        · simpa [s, V, hn] using ENNReal.ofReal_le_ofReal (ha n)
      _ = coded μ (⋃ i, V i) + ∑' n, (δ n : ℝ≥0∞) := by
        rw [tsum_add, measure_iUnion hv hm]
      _ < ENNReal.ofReal (ε / 2) + ENNReal.ofReal (ε / 2) :=
        ENNReal.add_lt_add ((measure_mono hu).trans_lt hμ) hb
      _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_halves]

/-- The countable-cover null test in the question. -/
def codeNull (A : Set (ℕ → Bool)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ s : ℕ → List Bool,
    A ⊆ ⋃ n, cell (s n) ∧ ∃ S : ℝ, HasSum (fun n => μ.val (s n)) S ∧ S < ε

/-- The null test is equivalent to outer measure zero, even for arbitrary sets. -/
theorem codeNull_iff (A : Set (ℕ → Bool)) : codeNull μ A ↔ coded μ A = 0 := by
  constructor
  · intro h
    by_contra! hA
    obtain ⟨ε, _, hε, hk⟩ := ENNReal.lt_iff_exists_real_btwn.mp (pos_of_ne_zero hA)
    obtain ⟨s, hs, S, hsum, hlt⟩ := h ε (ENNReal.ofReal_pos.mp hε)
    refine hk.not_ge ((measure_mono hs).trans ((measure_iUnion_le _).trans ?_))
    simp_rw [coded_cell]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun _ => μ.property.1 _) hsum.summable, hsum.tsum_eq]
    exact ENNReal.ofReal_le_ofReal hlt.le
  · intro h ε hε
    obtain ⟨U, hu, hU, hm⟩ := A.exists_isOpen_lt_of_lt (μ := coded μ)
      (ENNReal.ofReal (ε / 2)) (by rw [h]; positivity)
    obtain ⟨s, hs, hb⟩ := cheap_cover μ hU hε hm
    refine ⟨s, hu.trans hs, _, ?_, ENNReal.toReal_lt_of_lt_ofReal hb⟩
    rw [ENNReal.tsum_toReal_eq (fun _ => ENNReal.ofReal_ne_top)]
    simpa only [ENNReal.toReal_ofReal (μ.property.1 _)] using
      ENNReal.hasSum_toReal (hb.trans_le le_top).ne

/-- Mutual absolute continuity of the realized probabilities is exactly the target relation. -/
theorem equivMeasure_iff (ν : CantorProbMeasure) :
    EquivMeasure μ ν ↔ coded μ ≪ coded ν ∧ coded ν ≪ coded μ := by
  change (∀ A, codeNull μ A ↔ codeNull ν A) ↔ _
  simp_rw [codeNull_iff]
  exact ⟨fun h => ⟨fun {_} => (h _).mpr, fun {_} => (h _).mp⟩,
    fun h _ => ⟨fun hs => h.2 hs, fun hs => h.1 hs⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
