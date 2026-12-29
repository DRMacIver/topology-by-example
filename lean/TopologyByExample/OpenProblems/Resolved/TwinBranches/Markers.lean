/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-!
# A group with two points over each integer sequence

An entry consists of a sequence and an extra integer. A finitely supported table can
contribute a sum of entries, with the restriction that each selected entry has its first
nonzero digit at its own index. The sequence of a sum determines the selection uniquely.
This gives a base of clopen neighborhoods even though the extra integer is invisible
to the test on the first nonzero digit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TwinBranches

/-- An integer sequence and one extra integer. -/
abbrev Entry := (ℕ → ℤ) × ℤ
/-- A marker table with entries at only finitely many indices. -/
abbrev Table := ℕ →₀ Entry
/-- The underlying additive group. -/
abbrev Carrier := Entry × Table

/-- The sequence first differs from zero at the marker index. -/
def Good (k : ℕ) (x : Entry) : Prop := (∀ j < k, x.1 j = 0) ∧ x.1 k ≠ 0

/-- Every selected entry satisfies the first difference condition. -/
def Selects (M : Table) (s : Finset ℕ) : Prop := ∀ i ∈ s, Good i (M i)

/-- The table vanishes below the threshold and a selection sums to the given entry. -/
def small (n : ℕ) (g : Carrier) : Prop :=
  (∀ i < n, g.2 i = 0) ∧ ∃ s, Selects g.2 s ∧ g.1 = ∑ i ∈ s, g.2 i

theorem small_zero (n) : small n 0 :=
  ⟨fun _ _ ↦ rfl, ∅, by simp [Selects], by simp⟩

theorem small_mono {m n} {g} (h : n ≤ m) (hg : small m g) : small n g :=
  ⟨fun i hi ↦ hg.1 i (hi.trans_le h), hg.2⟩

theorem Selects.subset {M s} (h : Selects M s) : s ⊆ M.support := by
  intro i hi
  apply Finsupp.mem_support_iff.mpr
  exact fun e ↦ (h i hi).2 (by rw [e]; rfl)

private def digit (k : ℕ) : Entry →+ ℤ where
  toFun x := x.1 k
  map_zero' := rfl
  map_add' _ _ := rfl

private theorem first_digit {M : Table} {s t : Finset ℕ} (hs : Selects M s)
    (ht : Selects M t) {k : ℕ} (hk : k ∈ s) (hn : k ∉ t)
    (hmin : ∀ i ∈ s ∪ t, k ≤ i)
    (he : (∑ i ∈ s, (M i).1 k) = ∑ i ∈ t, (M i).1 k) : False := by
  rw [Finset.sum_eq_single_of_mem k hk, Finset.sum_eq_zero] at he
  · exact (hs k hk).2 he
  · intro i hi
    exact (ht i hi).1 k (lt_of_le_of_ne (hmin i (Finset.mem_union_right _ hi))
      (by rintro rfl; contradiction))
  · intro i hi hi'
    exact (hs i hi).1 k (lt_of_le_of_ne (hmin i (Finset.mem_union_left _ hi)) hi'.symm)

/-- A first disagreement between selections is visible in the corresponding digit. -/
theorem Selects.unique {M : Table} {s t} (hs : Selects M s) (ht : Selects M t)
    (he : (∑ i ∈ s, M i).1 = (∑ i ∈ t, M i).1) : s = t := by
  by_contra h
  have hne : ((s \ t) ∪ (t \ s)).Nonempty := by
    by_contra! hem
    apply h
    ext i
    have hm : i ∉ (s \ t) ∪ (t \ s) := by simp [hem]
    simp only [Finset.mem_union, Finset.mem_sdiff] at hm
    tauto
  let k := ((s \ t) ∪ (t \ s)).min' hne
  have hmin : ∀ i ∈ (s \ t) ∪ (t \ s), k ≤ i := fun _ hi ↦ Finset.min'_le _ _ hi
  have hst : Selects M (s \ t) := fun i hi ↦ hs i (Finset.mem_sdiff.mp hi).1
  have hts : Selects M (t \ s) := fun i hi ↦ ht i (Finset.mem_sdiff.mp hi).1
  have hd : digit k ((∑ i ∈ s, M i) - ∑ i ∈ t, M i) = 0 :=
    sub_eq_zero.mpr (congrFun he k)
  rw [← Finset.sum_sdiff_sub_sum_sdiff, map_sub, map_sum, map_sum, sub_eq_zero] at hd
  rcases Finset.mem_union.mp (Finset.min'_mem _ hne) with hk | hk
  · exact first_digit hst hts hk (fun h' ↦ (Finset.mem_sdiff.mp hk).2
      (Finset.mem_sdiff.mp h').1) hmin hd
  · exact first_digit hts hst hk (fun h' ↦ (Finset.mem_sdiff.mp hk).2
      (Finset.mem_sdiff.mp h').1) (by rwa [Finset.union_comm]) hd.symm


theorem Selects.zero_below {m : ℕ} {M s} (hs : Selects M s)
    (hM : ∀ i < m, M i = 0) (j : ℕ) (hj : j < m) :
    (∑ i ∈ s, M i).1 j = 0 := by
  change digit j (∑ i ∈ s, M i) = 0
  rw [map_sum]
  apply Finset.sum_eq_zero
  intro i hi
  have hmi : m ≤ i := le_of_not_gt fun h ↦
    (Finsupp.mem_support_iff.mp (hs.subset hi)) (hM i h)
  exact (hs i hi).1 j (hj.trans_le hmi)

private theorem split {M N : Table} (h : Disjoint M.support N.support) {s : Finset ℕ}
    (hs : Selects (M + N) s) :
    ∃ a b, Selects M a ∧ Selects N b ∧
      (∑ i ∈ s, (M + N) i) = (∑ i ∈ a, M i) + ∑ i ∈ b, N i := by
  have h₁ : ∀ i ∈ s ∩ M.support, (M + N) i = M i := by
    intro i hi
    have ho := Finset.disjoint_left.mp h (Finset.mem_inter.mp hi).2
    simp [Finsupp.notMem_support_iff.mp ho]
  have h₂ : ∀ i ∈ s \ M.support, (M + N) i = N i := by
    intro i hi
    simp [Finsupp.notMem_support_iff.mp (Finset.mem_sdiff.mp hi).2]
  refine ⟨s ∩ M.support, s \ M.support, fun i hi ↦ ?_, fun i hi ↦ ?_, ?_⟩
  · rw [← h₁ i hi]
    exact hs i (Finset.mem_inter.mp hi).1
  · rw [← h₂ i hi]
    exact hs i (Finset.mem_sdiff.mp hi).1
  rw [← s.sum_inter_add_sum_sdiff M.support]
  exact congrArg₂ (· + ·) (Finset.sum_congr rfl h₁) (Finset.sum_congr rfl h₂)

theorem small_add {g u : Carrier} {n : ℕ} (hg : small n g) (hu : small n u)
    (h : Disjoint g.2.support u.2.support) : small n (g + u) := by
  obtain ⟨hm, a, ha, he⟩ := hg
  obtain ⟨hn, b, hb, hf⟩ := hu
  have h₁ : ∀ i ∈ a, (g + u).2 i = g.2 i := by
    intro i hi
    have ho := Finset.disjoint_left.mp h (ha.subset hi)
    simp [Finsupp.notMem_support_iff.mp ho]
  have h₂ : ∀ i ∈ b, (g + u).2 i = u.2 i := by
    intro i hi
    have ho := Finset.disjoint_left.mp h.symm (hb.subset hi)
    simp [Finsupp.notMem_support_iff.mp ho]
  refine ⟨fun i hi ↦ by simp [hm i hi, hn i hi], a ∪ b, ?_, ?_⟩
  · intro i hi
    rcases Finset.mem_union.mp hi with h' | h'
    · rw [h₁ i h']
      exact ha i h'
    · rw [h₂ i h']
      exact hb i h'
  rw [Finset.sum_union (h.mono ha.subset hb.subset), Finset.sum_congr rfl h₁,
    Finset.sum_congr rfl h₂, Prod.fst_add, he, hf]


/-- Finitely many candidate sums can be tested on a sufficiently long prefix. -/
private theorem test (M : Table) (x : Entry) :
    ∀ᶠ m : ℕ in atTop, ∀ a, Selects M a →
      (∀ j < m, x.1 j = (∑ i ∈ a, M i).1 j) → x.1 = (∑ i ∈ a, M i).1 := by
  suffices h : ∀ᶠ m : ℕ in atTop, ∀ a ∈ M.support.powerset,
      (∀ j < m, x.1 j = (∑ i ∈ a, M i).1 j) → x.1 = (∑ i ∈ a, M i).1 by
    filter_upwards [h] with m hm a ha
    exact hm a (Finset.mem_powerset.mpr ha.subset)
  refine (eventually_all_finset _).mpr fun a _ ↦ ?_
  by_cases h : x.1 = (∑ i ∈ a, M i).1
  · exact Eventually.of_forall fun _ _ ↦ h
  obtain ⟨j, hj⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop j] with m hm he
  exact (hj (he j hm)).elim

/-- Membership in a given neighborhood is stable under sufficiently small translations. -/
theorem stable (g : Carrier) (n : ℕ) :
    ∃ m, ∀ u, small m u → (small n (g + u) ↔ small n g) := by
  obtain ⟨m, hnm, hm, htest⟩ :=
    ((eventually_ge_atTop n).and (((eventually_all_finset g.2.support).mpr
      fun i _ ↦ eventually_gt_atTop i).and (test g.2 g.1))).exists
  refine ⟨m, ?_⟩
  intro u hu
  have hd : Disjoint g.2.support u.2.support :=
    Finset.disjoint_left.mpr fun i hi hj ↦ (Finsupp.mem_support_iff.mp hj) (hu.1 i (hm i hi))
  refine ⟨?_, fun hg ↦ small_add hg (small_mono hnm hu) hd⟩
  rintro ⟨hz, s, hs, he⟩
  obtain ⟨a, b, ha, hb, hs'⟩ := split hd hs
  obtain ⟨t, ht, ht'⟩ := hu.2
  change g.1 + u.1 = ∑ i ∈ s, (g.2 + u.2) i at he
  rw [hs', ht'] at he
  have hseq := htest a ha fun j hj ↦ by
    have hj' := congrArg (fun p : Entry ↦ p.1 j) he
    simp only [Prod.fst_add, Pi.add_apply, ht.zero_below hu.1 j hj,
      hb.zero_below hu.1 j hj, add_zero] at hj'
    exact hj'
  have htb := ht.unique hb (by
    have h' := congrArg Prod.fst he
    simp only [Prod.fst_add, hseq, add_right_inj] at h'
    exact h')
  rw [htb] at he
  refine ⟨fun i hi ↦ ?_, a, ha, add_right_cancel he⟩
  simpa [hu.1 i (hi.trans_le hnm)] using hz i hi

theorem small_all {g : Carrier} (h : ∀ n, small n g) : g = 0 := by
  have he : g.2 = 0 := Finsupp.ext fun i ↦ (h (i + 1)).1 i i.lt_succ_self
  obtain ⟨s, _, hs⟩ := (h 0).2
  exact Prod.ext (by simpa [he] using hs) he

end TopologyByExample.OpenProblems.Resolved.TwinBranches
