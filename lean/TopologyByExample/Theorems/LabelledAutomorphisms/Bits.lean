/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.OcaTrivial
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Lemma

/-!
# Coordinates of continuous candidates for a lifting

On a basic cylinder, every nonconstant output bit of a continuous function on Cantor
space can be changed by toggling just one input coordinate. Choose such a coordinate
once for each cylinder and output bit. If, on the whole cylinder, the function is
obtained by gluing two functions on complementary inputs, the chosen coordinate
must be on the corresponding side of the partition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology PN

/-- A cylinder given by the first few bits of a finite set. -/
def window (w : ℕ × Finset ℕ) : Set (Set ℕ) := cyl (Iio w.1) w.2

lemma exists_window_subset {U : Set (Set ℕ)} (ho : IsOpen U) {x : Set ℕ} (hx : x ∈ U) :
    ∃ w, x ∈ window w ∧ window w ⊆ U := by
  obtain ⟨m, hm⟩ := exists_cyl_subset ho hx
  have ht : (x ∩ Iio m).Finite := (finite_Iio m).inter_of_right x
  have hw : window (m, ht.toFinset) = cyl (Iio m) x := by
    simp only [window, ht.coe_toFinset, cyl, inter_assoc, inter_self]
  exact ⟨_, hw.symm ▸ mem_cyl_self _ _, hw.symm ▸ hm⟩

/-- Two points of the cylinder, agreeing off coordinate d, can give different
values at output n. -/
def Active (F : Set ℕ → Set ℕ) (w : ℕ × Finset ℕ) (n d : ℕ) : Prop :=
  ∃ x ∈ window w, ∃ y ∈ window w, (∀ j, j ≠ d → (j ∈ x ↔ j ∈ y)) ∧
    ¬ (n ∈ F x ↔ n ∈ F y)

variable {F : Set ℕ → Set ℕ} {w : ℕ × Finset ℕ} {n : ℕ}

lemma constant_of_not_active (hc : Continuous F) (h : ¬ ∃ d, Active F w n d)
    {x y : Set ℕ} (hx : x ∈ window w) (hy : y ∈ window w) :
    n ∈ F x ↔ n ∈ F y := by
  let z (k : ℕ) := {j | if j < k then j ∈ y else j ∈ x}
  have hz (k : ℕ) : z k ∈ window w := by
    refine mem_cyl_iff.mpr fun j hj ↦ ?_
    by_cases hjk : j < k
    · simpa only [z, mem_ofPred_eq, ite_eq_left hjk] using mem_cyl_iff.mp hy j hj
    · simpa only [z, mem_ofPred_eq, ite_eq_right hjk] using mem_cyl_iff.mp hx j hj
  have h0 : z 0 = x := by ext j; simp [z]
  have hall (k : ℕ) : n ∈ F x ↔ n ∈ F (z k) := by
    induction k with
    | zero => rw [h0]
    | succ k ih =>
      refine ih.trans (by_contradiction fun hne ↦ h ⟨k, _, hz k, _, hz (k+1), ?_, hne⟩)
      intro j hj
      simp only [z, mem_ofPred_eq, show j < k+1 ↔ j < k by omega]
  have ha := (UnionH.isClopen_agree hc (continuous_const (y := F y)) n).isOpen
  obtain ⟨k, hk⟩ := exists_cyl_subset ha (show n ∈ F y ↔ n ∈ F y from Iff.rfl)
  exact (hall k).trans (hk (mem_cyl_iff.mpr fun j hj ↦ by
    simp only [z, mem_ofPred_eq, ite_eq_left (mem_Iio.mp hj)]))

/-- One coordinate that affects the output, with an arbitrary value for constant bits. -/
def coord (F : Set ℕ → Set ℕ) (w : ℕ × Finset ℕ) (n : ℕ) : ℕ :=
  Classical.epsilon (Active F w n)

/-- A candidate lifting, obtained from the coordinate choices on one cylinder. -/
def candidate (T : Set ℕ) (F : Set ℕ → Set ℕ) (w : ℕ × Finset ℕ) (A : Set ℕ) : Set ℕ :=
  {n ∈ T | coord F w n ∈ A}

lemma continuous_candidate (T : Set ℕ) (F : Set ℕ → Set ℕ) (w : ℕ × Finset ℕ) :
    Continuous (candidate T F w) := by
  refine continuous_of_forall_isClopen fun n ↦ ?_
  by_cases hn : n ∈ T
  · simpa only [candidate, mem_ofPred_eq, hn, true_and] using isClopen_mem (coord F w n)
  · simp [candidate, hn, isClopen_empty]

/-- Assemble two output pieces from complementary input pieces. -/
def combine (A U : Set ℕ) (G H : Set ℕ → Set ℕ) (x : Set ℕ) : Set ℕ :=
  G (x ∩ A) ∩ U ∪ H (x \ A) \ U

lemma continuous_combine {G H : Set ℕ → Set ℕ} (A U : Set ℕ)
    (hg : Continuous G) (hh : Continuous H) : Continuous (combine A U G H) :=
  continuous_union.comp (((continuous_inter_const U).comp
    (hg.comp (continuous_inter_const A))).prodMk
    ((continuous_diff_const U).comp (hh.comp (continuous_diff_const A))))

lemma coord_mem_iff {A U : Set ℕ} {G H : Set ℕ → Set ℕ} (ha : ∃ d, Active F w n d)
    (he : ∀ x ∈ window w, n ∈ F x ↔ n ∈ combine A U G H x) :
    coord F w n ∈ A ↔ n ∈ U := by
  obtain ⟨x, hx, y, hy, hxy, hne⟩ : Active F w n (coord F w n) := Classical.epsilon_spec ha
  by_cases hn : n ∈ U
  · refine iff_of_true (by_contradiction fun hd ↦ hne ?_) hn
    have heq : x ∩ A = y ∩ A := by
      ext j
      by_cases hj : j ∈ A
      · simp only [mem_inter_iff, hxy j (fun e ↦ hd (e ▸ hj))]
      · simp [hj]
    rw [he _ hx, he _ hy]
    simp [combine, heq, hn]
  · refine iff_of_false (fun hd ↦ hne ?_) hn
    have heq : x \ A = y \ A := by
      ext j
      by_cases hj : j ∈ A
      · simp [hj]
      · simp only [Set.mem_sdiff, hxy j (fun e ↦ hj (e.symm ▸ hd))]
    rw [he _ hx, he _ hy]
    simp [combine, heq, hn]

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
