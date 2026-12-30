/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanCover

/-!
# Eliminating the last generator of a tuple

Choose a pivot coordinate containing the latest generator in a tuple. A mask
records which other coordinates also use it. Subtracting the pivot there
leaves a tuple of earlier sums and one new coset element.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {r : OmegaOne → Cube} {n : ℕ}

/-- A distinguished coordinate and a mask on the remaining coordinates. -/
abbrev Pivot (n : ℕ) := Fin (n + 1) × (Fin n → Bool)

/-- Put the distinguished coordinate back into the tuple and add it
on the selected coordinates. -/
def assemble (p : Pivot n) (z : Power n × Cube) : Power (n + 1) :=
  p.1.insertNth z.2 fun i ↦ if p.2 i then z.1 i + z.2 else z.1 i

/-- Recover the lower tuple by subtracting the pivot on the selected coordinates. -/
def reduce (p : Pivot n) (x : Power (n + 1)) : Power n × Cube :=
  (fun i ↦ if p.2 i then x (p.1.succAbove i) - x p.1 else x (p.1.succAbove i), x p.1)

/-- The change of coordinates is a homeomorphism of the ambient products. -/
def pivot (p : Pivot n) : Power n × Cube ≃ₜ Power (n + 1) where
  toFun := assemble p
  invFun := reduce p
  left_inv := by
    rintro ⟨y, t⟩
    refine Prod.ext (funext fun i ↦ ?_) ?_
    · simp only [reduce, assemble, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
      split <;> simp
    · simp only [assemble, reduce, Fin.insertNth_apply_same]
  right_inv := by
    intro x
    funext j
    rcases p.1.eq_self_or_eq_succAbove j with rfl | ⟨i, rfl⟩
    · simp only [assemble, reduce, Fin.insertNth_apply_same]
    · simp only [assemble, reduce, Fin.insertNth_apply_succAbove]
      split <;> simp
  continuous_toFun := by
    unfold assemble
    apply Continuous.finInsertNth (A := fun _ ↦ Cube) p.1 continuous_snd
    apply continuous_pi
    intro i
    split
    · exact ((continuous_apply _).comp continuous_fst).add continuous_snd
    exact (continuous_apply _).comp continuous_fst
  continuous_invFun := by
    unfold reduce
    apply Continuous.prodMk _ (continuous_apply _)
    apply continuous_pi
    intro i
    split
    · exact (continuous_apply _).sub (continuous_apply _)
    exact continuous_apply _

private theorem sums_sub {S : Set OmegaOne} {x y : Cube}
    (hx : x ∈ sums r S) (hy : y ∈ sums r S) : x - y ∈ sums r S := by
  obtain ⟨s, hs, rfl⟩ := hx
  obtain ⟨t, ht, rfl⟩ := hy
  have h : s ∩ t ⊆ s ∪ t :=
    Finset.Subset.trans Finset.inter_subset_left Finset.subset_union_left
  refine ⟨(s ∪ t) \ (s ∩ t), fun i hi ↦ ?_, ?_⟩
  · exact (Finset.mem_union.mp (Finset.mem_sdiff.mp hi).1).elim (fun h ↦ hs h) (fun h ↦ ht h)
  unfold total
  rw [Finset.sum_sdiff_eq_sub h, sub_eq_add_neg, neg_eq_self, Finset.sum_union_inter,
    sub_eq_add_neg, neg_eq_self]

/-- The tuples using only generators up to a given stage. -/
def bounded (r : OmegaOne → Cube) (n : ℕ) (b : OmegaOne) : Set (Power n) :=
  {x | ∀ j, x j ∈ sums r (Iic b)}

/-- There are only countably many tuples below any stage. -/
theorem countable_bounded (r : OmegaOne → Cube) (n : ℕ) (b : OmegaOne) :
    (bounded r n b).Countable := by
  let T := sums r (Iic b)
  have : Countable T := (countable_sums r (OmegaOne.countable_Iic b)).to_subtype
  apply (countable_range fun g : Fin n → T ↦ fun i ↦ (g i).val).mono
  intro x hx
  exact mem_range.mpr ⟨fun i ↦ ⟨x i, hx i⟩, rfl⟩

/-- Every tuple above the bound can be transformed into an earlier tuple and one
new coset element by one of finitely many changes of coordinates. -/
theorem exists_pivot {x : Power (n + 1)} (hx : x ∈ tuples r (n + 1)) {b : OmegaOne}
    (hb : x ∉ bounded r (n + 1) b) :
    ∃ (p : Pivot n) (a : OmegaOne), b < a ∧ ∃ y : Power n, (∀ j, y j ∈ sums r (Iio a)) ∧
      ∃ s : Finset OmegaOne, (∀ j ∈ s, j < a) ∧ x = pivot p (y, r a + total r s) := by
  have hr (i) : x i ∈ range (total r) := hx i
  choose t ht using hr
  let u := Finset.univ.biUnion t
  have hu (i) (k) (hk : k ∈ t i) : k ∈ u :=
    Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, hk⟩
  have hex : ∃ a ∈ u, b < a := by
    by_contra! h
    exact hb fun i ↦ ⟨t i, fun k hk ↦ h k (hu i k hk), ht i⟩
  obtain ⟨k, hk, hbk⟩ := hex
  let a := u.max' ⟨k, hk⟩
  have ha : a ∈ u := u.max'_mem _
  have hle (i) (j) (h : j ∈ t i) : j ≤ a := Finset.le_max' _ _ (hu i j h)
  obtain ⟨j, -, hj⟩ := Finset.mem_biUnion.mp ha
  let p : Pivot n := (j, fun i ↦ decide (a ∈ t (j.succAbove i)))
  let y := (reduce p x).1
  have hlt (i) (k) (h : k ∈ (t i).erase a) : k < a :=
    lt_of_le_of_ne (hle i k (Finset.mem_erase.mp h).2) (Finset.mem_erase.mp h).1
  have hold (i) : total r ((t i).erase a) ∈ sums r (Iio a) :=
    ⟨_, fun k h ↦ hlt i k h, rfl⟩
  have he (i) (h : a ∈ t i) : r a + total r ((t i).erase a) = x i := by
    rw [total, Finset.add_sum_erase _ _ h]
    exact ht i
  refine ⟨p, a, hbk.trans_le (Finset.le_max' _ _ hk), y, fun i ↦ ?_, (t j).erase a,
    hlt j, ?_⟩
  · let l := j.succAbove i
    change (if decide (a ∈ t l) then x l - x j else x l) ∈ sums r (Iio a)
    by_cases hi : a ∈ t l
    · rw [ite_eq_left (decide_eq_true hi), ← he l hi, ← he j hj, add_sub_add_left_eq_sub]
      exact sums_sub (hold l) (hold j)
    rw [ite_eq_right (mt of_decide_eq_true hi)]
    exact ⟨t l, fun k h ↦ lt_of_le_of_ne (hle l k h) (fun he ↦ hi (he ▸ h)), ht l⟩
  rw [he j hj]
  exact ((pivot p).apply_symm_apply x).symm

end TopologyByExample.LuzinBoolean
