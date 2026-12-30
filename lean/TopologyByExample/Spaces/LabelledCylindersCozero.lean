/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
public import TopologyByExample.Theorems.CozeroComplements

/-!
# A cozero set without a cozero complement

If a continuous real function vanishes on infinitely many first-letter cylinders, the
sparse rows force it to vanish on all but countably many such cylinders. Interleave
words witnessing a lower bound for its absolute value with words from the zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

variable {ι : Type}

open Space

private def alternate (d : ℕ → Word ι) (u : ℕ ↪ Letter ι) (k : ℕ) : Word ι :=
  if k % 2 = 0 then d (k / 2) else fun _ ↦ u (k / 2)

private theorem alternate_even (d : ℕ → Word ι) (u : ℕ ↪ Letter ι) (k : ℕ) :
    alternate d u (2 * k) = d k := by
  rw [alternate, ite_eq_left (by omega), show 2 * k / 2 = k by omega]

private theorem alternate_odd (d : ℕ → Word ι) (u : ℕ ↪ Letter ι) (k : ℕ) :
    alternate d u (2 * k + 1) = fun _ ↦ u k := by
  rw [alternate, ite_eq_right (by omega), show (2 * k + 1) / 2 = k by omega]

variable [Infinite ι]

private theorem alternate_sparse {d : ℕ → Word ι} {u : ℕ ↪ Letter ι}
    (hd : Row.Sparse d) (hu : ∀ n, d n 0 ∉ range u) : Row.Sparse (alternate d u) := by
  constructor
  · intro i j he
    change alternate d u i 0 = alternate d u j 0 at he
    unfold alternate at he
    split_ifs at he
    · have := hd.1 he
      omega
    · exact (hu _ ⟨_, he.symm⟩).elim
    · exact (hu _ ⟨_, he⟩).elim
    · have := u.injective he
      omega
  · intro r
    have hl : ∀ᶠ n in atTop, u n ≠ label ι r := by
      by_cases h : ∃ i, u i = label ι r
      · obtain ⟨i, hi⟩ := h
        exact (eventually_gt_atTop i).mono fun _ hj h ↦ hj.ne (u.injective (hi.trans h.symm))
      · exact Eventually.of_forall fun i hi ↦ h ⟨i, hi⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp ((hd.2 r).and hl)
    refine eventually_atTop.mpr ⟨2 * k, fun n hn ↦ ?_⟩
    obtain ⟨ha, hb⟩ := hk (n / 2) (by omega)
    unfold alternate
    split
    · exact ha
    · rintro ⟨_, _, he⟩
      exact hb he

private def high (f : Space ι → ℝ) (ε : ℝ) (m : ℕ) : Set (Letter ι) :=
  (fun d : Word ι ↦ d 0) '' {d | ∀ w ∈ cylinder d m, ε < |f (ordinary w)|}

private theorem high_countable (u : ℕ ↪ Letter ι) {f : Space ι → ℝ} (hf : Continuous f)
    (hz : ∀ w : Word ι, w 0 ∈ range u → f (ordinary w) = 0) {ε : ℝ} (hε : 0 < ε)
    (m : ℕ) : (high f ε m).Countable := by
  by_contra hbad
  obtain ⟨d, hd, hs⟩ := Row.exists_sparse (P := fun d : Word ι ↦
      d 0 ∉ range u ∧ ∀ w ∈ cylinder d m, ε < |f (ordinary w)|) (by
    intro S hS
    have hC := hS.union (countable_range u)
    obtain ⟨_, ⟨d, hd, rfl⟩, h⟩ := Set.not_subset.mp (fun h ↦ hbad (hC.mono h))
    exact ⟨d, fun h' ↦ h (Or.inl h'), fun h' ↦ h (Or.inr h'), hd⟩)
  let r : family ι := ⟨_, seed_mem _ (alternate_sparse hs (fun n ↦ (hd n).1)) m⟩
  have hzero : f (added r) = 0 := by
    by_contra hne
    obtain ⟨k, hk⟩ := mem_nhds_iff.mp
      ((isOpen_ne_fun hf (continuous_const (y := (0 : ℝ)))).mem_nhds hne)
    obtain ⟨w, hw⟩ := r.val.cell_nonempty (2 * k + 1)
    have he : w 0 = alternate d u (2 * k + 1) 0 := Row.split_eq hw
    rw [alternate_odd] at he
    exact hk (show ordinary w ∈ basic (added r) k from ⟨2 * k + 1, by omega, hw⟩)
      (hz w ⟨k, he.symm⟩)
  have hb : |f (added r)| < ε := by rwa [hzero, abs_zero]
  obtain ⟨k, hk⟩ := mem_nhds_iff.mp ((isOpen_lt hf.abs continuous_const).mem_nhds hb)
  obtain ⟨w, hw⟩ := r.val.cell_nonempty (2 * k)
  have hm : w ∈ cylinder (alternate d u (2 * k)) m :=
    cylinder_anti _ (Nat.le_succ m) (r.val.cell_subset _ hw)
  rw [alternate_even] at hm
  exact ((hd k).2 w hm).not_ge (le_of_lt (hk
    (show ordinary w ∈ basic (added r) k from ⟨2 * k, by omega, hw⟩)))

/-- A continuous function vanishing on infinitely many first-letter cylinders
vanishes on all but countably many first-letter cylinders. -/
theorem countable_support (u : ℕ ↪ Letter ι) {f : Space ι → ℝ} (hf : Continuous f)
    (hz : ∀ w : Word ι, w 0 ∈ range u → f (ordinary w) = 0) :
    ((fun d : Word ι ↦ d 0) '' {d | f (ordinary d) ≠ 0}).Countable := by
  have hc (n : ℕ) := countable_iUnion (high_countable u hf hz
    (show 0 < (1 : ℝ) / (n + 1) from one_div_pos.mpr (Nat.cast_add_one_pos _)))
  apply (countable_iUnion hc).mono
  rintro _ ⟨d, hd, rfl⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr hd)
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp ((isOpen_lt continuous_const hf.abs).mem_nhds hn)
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨m, d, fun w hw ↦ hm
    (show ordinary w ∈ basic (ordinary d) m from hw), rfl⟩⟩

/-- A countable union of disjoint first-letter cylinders has no cozero complement. -/
theorem not_cozeroComplementedSpace : ¬ CozeroComplementedSpace (Space ι) := by
  classical
  intro h
  let u : ℕ ↪ Letter ι := Infinite.natEmbedding _
  let B (n : ℕ) := basic (constant (u n)) 1
  let U := ⋃ n, B n
  have hu : IsCozero U := by
    change IsCozero (⋃ n, B n)
    rw [← sUnion_range]
    refine isCozero_sUnion (countable_range _) (forall_mem_range.mpr fun n ↦ ?_)
    refine ⟨(B n).indicator (fun _ ↦ 1), (isClopen_basic _ _).continuous_indicator
      continuous_const, ?_⟩
    ext x
    by_cases hx : x ∈ B n <;> simp [hx]
  obtain ⟨V, hv, hd, he⟩ := h.out _ hu
  have ho := hu.isOpen.union hv.isOpen
  obtain ⟨f, hf, hf'⟩ := hv
  have hvf (x) : f x ≠ 0 ↔ x ∈ V := by
    rw [← not_iff_not, not_not]
    exact (Set.ext_iff.mp hf' x)
  have hz (w : Word ι) (hw : w 0 ∈ range u) : f (ordinary w) = 0 := by
    by_contra hne
    obtain ⟨k, hk⟩ := hw
    refine disjoint_left.mp hd (mem_iUnion.mpr ⟨k, ?_⟩) ((hvf _).mp hne)
    intro i hi
    obtain rfl : i = 0 := by omega
    exact hk.symm
  apply not_countable_univ (α := Letter ι)
  apply ((countable_range u).union (countable_support u hf hz)).mono
  intro a _
  obtain ⟨y, hy, hy'⟩ := he.inter_open_nonempty _ (isOpen_basic (constant a) 1)
    ⟨_, self_mem_basic _ _⟩
  obtain ⟨w, hw, hw'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
    ((isOpen_basic _ _).inter ho) ⟨y, hy, hy'⟩
  have ha : w 0 = a := hw 0 Nat.zero_lt_one
  rcases hw' with h | h
  · obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact Or.inl ⟨n, (hn 0 Nat.zero_lt_one).symm.trans ha⟩
  · exact Or.inr ⟨w, (hvf _).mpr h, ha⟩

end TopologyByExample.LabelledCylinders
