/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Choose

/-!
# Simultaneous fusion over finite subsets

A finite stem and an infinite reservoir describe all infinite sets containing the stem and
contained in its union with the reservoir. To pass from one such set to a whole interval of
them, we have to keep the requirements for *all* subsets of the points chosen so far.
The predicate in `fusion` can express increasing requirements as the construction proceeds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Ellentuck

variable (P : ℕ → Finset ℕ → Set ℕ → Prop)
  (mono : ∀ k s A B, B ⊆ A → P k s A → P k s B)
  (step : ∀ k s A, A.Infinite → P k s A → ∃ B ⊆ A, B.Infinite ∧ P (k + 1) s B ∧
    ∀ i ∈ B, P (k + 1) (insert i s) B)

include mono step

/-- Thin once for each of finitely many stems. -/
private theorem thin_stems (k : ℕ) (s : Finset ℕ) (A : Set ℕ) (hA : A.Infinite)
    (T : Finset (Finset ℕ)) (h : ∀ t ∈ T, P k (s ∪ t) A) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ t ∈ T, P (k + 1) (s ∪ t) B ∧
      ∀ i ∈ B, P (k + 1) (insert i (s ∪ t)) B := by
  induction T using Finset.induction_on with
  | empty => exact ⟨A, subset_rfl, hA, fun t ht ↦ (Finset.notMem_empty t ht).elim⟩
  | @insert t T _ ih =>
    obtain ⟨B, hBA, hB, hT⟩ := ih fun u hu ↦ h u (Finset.mem_insert_of_mem hu)
    obtain ⟨C, hCB, hC, h₀, h₁⟩ := step k (s ∪ t) B hB
      (mono _ _ _ _ hBA (h _ (Finset.mem_insert_self _ _)))
    refine ⟨C, hCB.trans hBA, hC, fun u hu ↦ ?_⟩
    rcases Finset.mem_insert.mp hu with rfl | hu
    · exact ⟨h₀, h₁⟩
    · exact ⟨mono _ _ _ _ hCB (hT u hu).1,
        fun i hi ↦ mono _ _ _ _ hCB ((hT u hu).2 i (hCB hi))⟩

/-- Simultaneous fusion. Suppose a requirement persists when the reservoir is thinned.
Suppose also that it can be advanced one stage, both for the old stem and for each
one-point extension, after passing to an infinite subset. Then a single infinite set `B`
works for all intermediate sets `X`. At arbitrarily late stages `X` admits a stem covering
any prescribed finite part of it for which the requirement holds on the rest of `X`. -/
theorem fusion (s : Finset ℕ) (A : Set ℕ) (hA : A.Infinite) (h : P 0 s A) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ X : Set ℕ, ↑s ⊆ X → X ⊆ ↑s ∪ B →
      ∀ (n : ℕ) (t : Finset ℕ), ↑t ⊆ X →
        ∃ k ≥ n, ∃ r : Finset ℕ, t ⊆ r ∧ ↑r ⊆ X ∧ P k r (X \ ↑r) := by
  classical
  let good (k : ℕ) (q : Finset ℕ × Set ℕ) :=
    q.2.Infinite ∧ ∀ t ∈ q.1.powerset, P k (s ∪ t) q.2
  have next (k : ℕ) (q : Finset ℕ × Set ℕ) (hq : good k q) :
      ∃ p : Finset ℕ × Set ℕ, good (k + 1) p ∧ q.1 ⊆ p.1 ∧
        (↑p.1 : Set ℕ) ∪ p.2 ⊆ ↑q.1 ∪ q.2 ∧ ∃ i ∈ p.1, k < i := by
    obtain ⟨B, hBq, hB, hT⟩ := thin_stems P mono step k s _ hq.1 _ hq.2
    obtain ⟨i, hi, hki⟩ := hB.exists_gt k
    refine ⟨(insert i q.1, B), ⟨hB, ?_⟩, Finset.subset_insert _ _, ?_, i,
      Finset.mem_insert_self _ _, hki⟩
    · intro t ht
      rw [Finset.powerset_insert, Finset.mem_union] at ht
      rcases ht with ht | ht
      · exact (hT t ht).1
      · obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ht
        rw [Finset.union_insert]
        exact (hT u hu).2 i hi
    · refine union_subset ?_ (hBq.trans subset_union_right)
      intro j hj
      exact (Finset.mem_insert.mp hj).elim (fun e ↦ Or.inr (e.symm ▸ hBq hi)) Or.inl
  choose! advance ha using next
  let q : ℕ → Finset ℕ × Set ℕ := Nat.rec (∅, A) advance
  have hq : ∀ k, good k (q k) := by
    intro k
    induction k with
    | zero =>
      refine ⟨hA, fun t ht ↦ ?_⟩
      have ht' : t = ∅ := Finset.subset_empty.mp (Finset.mem_powerset.mp ht)
      rw [ht', Finset.union_empty]
      exact h
    | succ k ih => exact (ha k (q k) ih).1
  have hf : Monotone fun k ↦ ((q k).1 : Set ℕ) :=
    monotone_nat_of_le_succ fun k ↦ Finset.coe_subset.mpr (ha k (q k) (hq k)).2.1
  have hd : Antitone fun k ↦ ((q k).1 : Set ℕ) ∪ (q k).2 :=
    antitone_nat_of_succ_le fun k ↦ (ha k (q k) (hq k)).2.2.1
  let B : Set ℕ := ⋃ k, ((q k).1 : Set ℕ)
  have hb (k : ℕ) : B ⊆ ↑(q k).1 ∪ (q k).2 := by
    refine iUnion_subset fun m ↦ ?_
    rcases le_total m k with hmk | hkm
    · exact (hf hmk).trans subset_union_left
    · exact subset_union_left.trans (hd hkm)
  refine ⟨B, ?_, ?_, fun X hs hX n t ht ↦ ?_⟩
  · have h₀ : B ⊆ (↑(∅ : Finset ℕ) : Set ℕ) ∪ A := hb 0
    simpa only [Finset.coe_empty, empty_union] using h₀
  · apply Set.infinite_iff_exists_gt.mpr
    intro k
    obtain ⟨i, hi, hki⟩ := (ha k (q k) (hq k)).2.2.2
    exact ⟨i, mem_iUnion.mpr ⟨k + 1, hi⟩, hki⟩
  · have hm : Monotone fun k ↦ (s : Set ℕ) ∪ ↑(q k).1 :=
      fun _ _ h ↦ union_subset_union_right _ (hf h)
    obtain ⟨m, hm'⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
      (s := t) (by rw [← union_iUnion]; exact ht.trans hX)
    let k := max m n
    let u := (q k).1.filter fun i ↦ i ∈ X
    have hu : P k (s ∪ u) (q k).2 :=
      (hq k).2 u (Finset.mem_powerset.mpr (Finset.filter_subset _ _))
    refine ⟨k, le_max_right _ _, s ∪ u, ?_, ?_, mono _ _ _ _ ?_ hu⟩
    · intro i hi
      rcases hm (le_max_left m n) (hm' hi) with h | h
      · exact Finset.mem_union_left _ h
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨h, ht hi⟩)
    · intro i hi
      exact (Finset.mem_union.mp hi).elim (fun h ↦ hs h) (fun h ↦ (Finset.mem_filter.mp h).2)
    · rintro i ⟨hi, hni⟩
      rcases hX hi with h | h
      · exact (hni (Finset.mem_union_left _ h)).elim
      · exact (hb k h).resolve_left fun hf ↦
          hni (Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hf, hi⟩))

end TopologyByExample.Ellentuck
