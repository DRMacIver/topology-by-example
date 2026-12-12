/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CompleteErdos
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# The finite levels of a reciprocal-coordinate point

Each nonzero coordinate of a complete Erdős space point belongs to a unique finite
level. These levels are disjoint, and the total squared norm is the sum of the
squared norms of the levels. Conversely, any disjoint sequence of finite levels with
summable squared norms determines a point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Solutions.ErdosLevels

/-- The reciprocal value at level `k`. -/
@[expose] def weight (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

/-- Every level has positive weight. -/
theorem weight_pos (k : ℕ) : 0 < weight k := by
  unfold weight
  positivity

/-- The positive weights are strictly decreasing. -/
theorem weight_strictAnti : StrictAnti weight := by
  intro i j hij
  apply one_div_lt_one_div_of_lt
  · positivity
  · exact add_lt_add_left (Nat.cast_lt.mpr hij) 1

private theorem summable_sq (x : CompleteErdos.Ambient) : Summable fun i ↦ (x i) ^ 2 := by
  have h := (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using h

private theorem finite_level (x : CompleteErdos) (k : ℕ) :
    {i : ℕ | x.val i = weight k}.Finite := by
  let S := {i : ℕ | x.val i = weight k}
  have h : Summable (fun _ : S ↦ weight k ^ 2) :=
    ((summable_sq x.val).comp_injective Subtype.val_injective).congr
      (fun i ↦ congrArg (fun u : ℝ ↦ u ^ 2) i.property)
  let : Finite S := Finite.of_summable_const (sq_pos_of_pos (weight_pos k)) h
  exact Set.toFinite S

/-- The indices of the coordinates of `x` with value `weight k`. -/
def level (x : CompleteErdos) (k : ℕ) : Finset ℕ := (finite_level x k).toFinset

/-- Membership in a level is the corresponding coordinate equality. -/
@[simp] theorem mem_level (x : CompleteErdos) (k i : ℕ) :
    i ∈ level x k ↔ x.val i = weight k :=
  (finite_level x k).mem_toFinset

/-- Distinct levels of a point are disjoint. -/
theorem level_disjoint (x : CompleteErdos) :
    Pairwise fun i j ↦ Disjoint (level x i) (level x j) := by
  intro i j hij
  refine Finset.disjoint_left.2 fun n hi hj ↦ hij ?_
  exact weight_strictAnti.injective (((mem_level x i n).1 hi).symm.trans ((mem_level x j n).1 hj))

/-- The contribution of one level to the squared norm of the point. -/
@[expose] def energy (s : ℕ → Finset ℕ) (k : ℕ) : ℝ := (s k).card * weight k ^ 2

private def term (s : ℕ → Finset ℕ) (k i : ℕ) : ℝ :=
  if i ∈ s k then weight k ^ 2 else 0

private theorem term_nonneg (s : ℕ → Finset ℕ) (k i : ℕ) : 0 ≤ term s k i := by
  unfold term
  split_ifs
  · positivity
  · exact le_rfl

private theorem term_row_summable (s : ℕ → Finset ℕ) (k : ℕ) :
    Summable (term s k) :=
  summable_of_ne_finset_zero (s := s k) fun _ hi ↦ ite_eq_right hi

private theorem term_row_sum (s : ℕ → Finset ℕ) (k : ℕ) :
    ∑' i, term s k i = energy s k := by
  rw [tsum_eq_sum (s := s k) (f := term s k) (fun _ hi ↦ ite_eq_right hi)]
  simp [term, energy]

private theorem term_col_eq (s : ℕ → Finset ℕ)
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) {k i : ℕ} (hi : i ∈ s k) :
    ∀ l ≠ k, term s l i = 0 :=
  fun _ hl ↦ ite_eq_right fun hil ↦ Finset.disjoint_left.1 (hd hl) hil hi

private theorem term_col (s : ℕ → Finset ℕ) (hd : Pairwise fun k l ↦ Disjoint (s k) (s l))
    (c : ℕ → ℝ) (hmem : ∀ {k i}, i ∈ s k → c i = weight k)
    (hzero : ∀ i, (∀ k, i ∉ s k) → c i = 0) (i : ℕ) :
    HasSum (fun k ↦ term s k i) (c i ^ 2) := by
  by_cases hi : ∃ k, i ∈ s k
  · obtain ⟨k, hk⟩ := hi
    have hs : Summable (fun l ↦ term s l i) :=
      summable_of_ne_finset_zero (s := {k}) fun l hl ↦
        term_col_eq s hd hk l (Finset.notMem_singleton.1 hl)
    have hterm : (∑' l, term s l i) = c i ^ 2 :=
      (tsum_eq_single k (term_col_eq s hd hk)).trans (by simp [term, hk, hmem hk])
    exact hterm ▸ hs.hasSum
  · have hnone : ∀ k, i ∉ s k := not_exists.1 hi
    simp [term, hnone, hzero i hnone]

private theorem summable_sq_iff_energy (s : ℕ → Finset ℕ)
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) (c : ℕ → ℝ)
    (hmem : ∀ {k i}, i ∈ s k → c i = weight k)
    (hzero : ∀ i, (∀ k, i ∉ s k) → c i = 0) :
    (Summable fun i ↦ c i ^ 2) ↔ Summable (energy s) := by
  have hrow := summable_prod_of_nonneg (f := fun p : ℕ × ℕ ↦ term s p.1 p.2)
    (fun p ↦ term_nonneg s p.1 p.2)
  have hcol := summable_prod_of_nonneg (f := fun p : ℕ × ℕ ↦ term s p.2 p.1)
    (fun p ↦ term_nonneg s p.2 p.1)
  simp only [term_row_summable, forall_const, term_row_sum, true_and] at hrow
  have hc (i : ℕ) := term_col s hd c hmem hzero i
  simp only [fun i ↦ (hc i).summable, forall_const, fun i ↦ (hc i).tsum_eq, true_and] at hcol
  exact hcol.symm.trans ⟨fun h ↦ hrow.1 h.prod_symm, fun h ↦ (hrow.2 h).prod_symm⟩

private theorem coord_eq_zero_of_not_mem_level (x : CompleteErdos) (i : ℕ)
    (h : ∀ k, i ∉ level x k) : x.val i = 0 := by
  rcases x.property i with hzero | ⟨k, hk⟩
  · exact hzero
  · exact (h k ((mem_level x k i).2 hk.symm)).elim

/-- The squared norms of the levels of a point are summable. -/
theorem summable_energy (x : CompleteErdos) : Summable (energy (level x)) :=
  (summable_sq_iff_energy (level x) (level_disjoint x) (fun i ↦ x.val i)
    (fun {_ _} h ↦ (mem_level _ _ _).1 h) (coord_eq_zero_of_not_mem_level x)).1 (summable_sq x.val)

/-- The sum of the levels' squared norms is the squared norm of the point. -/
theorem norm_sq_eq (x : CompleteErdos) : ‖x.val‖ ^ 2 = ∑' k, energy (level x) k := by
  have hnorm := lp.norm_rpow_eq_tsum (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x.val
  have hnorm' : ‖x.val‖ ^ 2 = ∑' i, (x.val i) ^ 2 := by
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using hnorm
  let s := level x
  have hc (i : ℕ) := term_col s (level_disjoint x) (fun i ↦ x.val i)
    (fun {_ _} h ↦ (mem_level _ _ _).1 h) (coord_eq_zero_of_not_mem_level x) i
  have hs : Summable (fun p : ℕ × ℕ ↦ term s p.1 p.2) :=
    (summable_prod_of_nonneg fun p ↦ term_nonneg s p.1 p.2).2
      ⟨term_row_summable s, by simpa only [term_row_sum] using summable_energy x⟩
  rw [hnorm']
  simpa only [fun i ↦ (hc i).tsum_eq, term_row_sum] using
    hs.tsum_comm' (term_row_summable s) (fun i ↦ (hc i).summable)

private def coordinate (s : ℕ → Finset ℕ) (i : ℕ) : ℝ := by
  classical
  exact if h : ∃ k, i ∈ s k then weight h.choose else 0

private theorem coordinate_of_mem {s : ℕ → Finset ℕ}
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) {k i : ℕ} (hi : i ∈ s k) :
    coordinate s i = weight k := by
  let h : ∃ l, i ∈ s l := ⟨k, hi⟩
  rw [coordinate, dite_eq_left h]
  have heq : h.choose = k := by
    by_contra hn
    exact Finset.disjoint_left.1 (hd hn) h.choose_spec hi
  rw [heq]

private theorem coordinate_of_not_mem {s : ℕ → Finset ℕ} {i : ℕ}
    (hi : ∀ k, i ∉ s k) : coordinate s i = 0 :=
  by unfold coordinate; rw [dite_eq_right (not_exists.2 hi)]

/-- Realize disjoint finite levels of summable total energy as a complete Erdős point. -/
def realize (s : ℕ → Finset ℕ) (hd : Pairwise fun i j ↦ Disjoint (s i) (s j))
    (hs : Summable (energy s)) : CompleteErdos :=
  ⟨⟨coordinate s, by
      apply memℓp_gen
      have h := (summable_sq_iff_energy s hd (coordinate s)
        (fun {_ _} h ↦ coordinate_of_mem hd h) (fun _ ↦ coordinate_of_not_mem)).2 hs
      simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using h⟩,
    fun i ↦ by
      by_cases hi : ∃ k, i ∈ s k
      · obtain ⟨k, hk⟩ := hi
        exact Or.inr ⟨k, (coordinate_of_mem hd hk).symm⟩
      · exact Or.inl (coordinate_of_not_mem (not_exists.1 hi))⟩

/-- A coordinate on one of the realized levels has the prescribed weight. -/
theorem realize_val_apply_of_mem {s : ℕ → Finset ℕ}
    {hd : Pairwise fun i j ↦ Disjoint (s i) (s j)} {hs : Summable (energy s)}
    {k i : ℕ} (hi : i ∈ s k) : (realize s hd hs).val i = weight k :=
  coordinate_of_mem hd hi

/-- A coordinate on no realized level is zero. -/
theorem realize_val_apply_of_not_mem {s : ℕ → Finset ℕ}
    {hd : Pairwise fun i j ↦ Disjoint (s i) (s j)} {hs : Summable (energy s)}
    {i : ℕ} (hi : ∀ k, i ∉ s k) : (realize s hd hs).val i = 0 :=
  coordinate_of_not_mem hi

/-- Realization recovers the specified levels. -/
@[simp] theorem level_realize (s : ℕ → Finset ℕ)
    (hd : Pairwise fun i j ↦ Disjoint (s i) (s j)) (hs : Summable (energy s)) :
    level (realize s hd hs) = s := by
  funext k
  ext i
  rw [mem_level]
  refine ⟨fun hi ↦ ?_, realize_val_apply_of_mem⟩
  by_cases hex : ∃ l, i ∈ s l
  · obtain ⟨l, hl⟩ := hex
    have hlk := weight_strictAnti.injective ((realize_val_apply_of_mem hl).symm.trans hi)
    rwa [← hlk]
  · have hz := realize_val_apply_of_not_mem (hd := hd) (hs := hs) (not_exists.1 hex)
    rw [hz] at hi
    exact (weight_pos k).ne' hi.symm |>.elim

/-- The levels determine the original point. -/
theorem level_injective : Function.Injective level := by
  intro x y hxy
  apply Subtype.ext
  apply lp.ext
  funext i
  by_cases hex : ∃ k, i ∈ level x k
  · obtain ⟨k, hk⟩ := hex
    exact ((mem_level x k i).1 hk).trans ((mem_level y k i).1 (hxy ▸ hk)).symm
  · exact (coord_eq_zero_of_not_mem_level x i (not_exists.1 hex)).trans
      (coord_eq_zero_of_not_mem_level y i (hxy ▸ not_exists.1 hex)).symm

end TopologyByExample.OpenProblems.Solutions.ErdosLevels
