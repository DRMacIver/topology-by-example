/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongChoice

/-!
# Grouping the new support points into disjoint blocks

A sequence of finite sets that eventually misses every individual
point admits a disjoint subsequence. The selected original row indices
can simultaneously be made strictly increasing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal Function

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable {I : Type} {F : Supports I} {x : Tuple} {s : Array}

/-- Each selected coordinate uses an old support eventually, or uses
each new left support eventually along the corresponding block. -/
def Resolves (F : Supports I) (x : Tuple) (s : Array) (P : ℕ → Set D) : Prop :=
  ∃ v : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (v n).1) ∧ Stable x (s ∘ v) ∧
    ∀ i, (∃ A, Basic F x i A ∧ ∀ᶠ n in atTop, s (v n) i ∈ A) ∨
      ∀ a, ∀ᶠ b in atTop, s (v (Nat.pair a b)) i ∈ P a

private theorem separate_blocks {v : ℕ → ℕ × ℕ} {G : ℕ → Set D}
    (hv : Tendsto (fun n ↦ (v n).1) atTop atTop) (hg : ∀ n, (G n).Finite)
    (ht : ∀ d, ∀ᶠ n in atTop, d ∉ G n) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ StrictMono (fun n ↦ (v (φ n)).1) ∧
      Pairwise (Disjoint on (G ∘ φ)) := by
  have step (i : ℕ) : ∃ j, i < j ∧ (v i).1 < (v j).1 ∧ ∀ k ≤ i, Disjoint (G k) (G j) := by
    have h : ∀ᶠ j in atTop, ∀ k ∈ Iic i, Disjoint (G k) (G j) :=
      (finite_Iic i).eventually_all.mpr fun k _ ↦
        ((hg k).eventually_all.mpr fun d _ ↦ ht d).mono fun _ hd ↦
          disjoint_left.mpr fun _ hk ↦ hd _ hk
    exact ((eventually_gt_atTop i).and ((hv.eventually (eventually_gt_atTop (v i).1)).and h)).exists
  choose f hf using step
  let φ (n) := f^[n] 0
  have he (n) : φ (n+1) = f (φ n) := iterate_succ_apply' _ _ _
  have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦
    (hf (φ i)).1.trans_eq (he i).symm
  have hd {i j} (h : i < j) : Disjoint (G (φ i)) (G (φ j)) := by
    cases j with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ j =>
      rw [he]
      exact (hf (φ j)).2.2 _ (hφ.monotone (Nat.le_of_lt_succ h))
  refine ⟨φ, hφ, strictMono_nat_of_lt_succ fun i ↦ ?_, fun i j hij ↦
    (lt_or_gt_of_ne hij).elim hd (fun h ↦ (hd h).symm)⟩
  rw [he]
  exact (hf _).2.1

private theorem union_meets {G : ℕ → Set D} {T : Set D} (hg : ∀ n, (G n).Finite)
    (ht : ∀ᶠ n in atTop, Disjoint (G n) T) : (T ∩ ⋃ n, G n).Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp ht
  apply ((finite_Iio N).biUnion (t := G) fun i _ ↦ hg i).subset
  intro d hd
  obtain ⟨n, ha⟩ := mem_iUnion.mp hd.2
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ disjoint_left.mp (hn n h) ha hd.1, ha⟩

/-- Group the new support points into disjoint row-finite blocks. -/
theorem choose_blocks (hi : #I < pseudoIntersectionNumber) (hs : Feasible F x s) :
    ∃ P : ℕ → Set D, (∀ a, RowFinite (P a)) ∧ Pairwise (Disjoint on P) ∧
      (∀ b i a, (F b i ∩ P a).Finite) ∧ Resolves F x s P := by
  obtain ⟨v, G, hv, hstab, hg, ht, hm⟩ := choose_tuples F x s hi hs
  have hrow (d : D) : ∀ᶠ n in atTop, Disjoint (G n) (row d.1) := ht (.inr d)
  have hpt (d : D) : ∀ᶠ n in atTop, d ∉ G n := (hrow d).mono fun _ h hd ↦
    disjoint_left.mp h hd rfl
  obtain ⟨φ, hφ, hv', hd⟩ := separate_blocks hv hg hpt
  let P a := ⋃ b, G (φ (Nat.pair a b))
  have sub (a) : P a ⊆ ⋃ n, G n := iUnion_subset fun _ ↦ subset_iUnion G _
  refine ⟨P, fun a k ↦ (union_meets hg (hrow (k, 0))).subset
    (inter_subset_inter Subset.rfl (sub a)), ?_, fun b i a ↦
    (union_meets hg (ht (.inl (b, i)))).subset (inter_subset_inter Subset.rfl (sub a)),
    v ∘ φ, hv', fun i d ↦ hφ.tendsto_atTop.eventually (hstab i d), fun i ↦ ?_⟩
  · intro a b h
    refine disjoint_left.mpr fun d ha hb ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp ha
    obtain ⟨k, hk⟩ := mem_iUnion.mp hb
    exact disjoint_left.mp (hd (show Nat.pair a j ≠ Nat.pair b k from
      fun h' ↦ h (Nat.pair_eq_pair.mp h').1)) hj hk
  rcases hm i with ⟨A, ha, hh⟩ | hi
  · exact .inl ⟨A, ha, hφ.tendsto_atTop.eventually hh⟩
  right
  intro a
  have hp : Tendsto (Nat.pair a) atTop atTop :=
    tendsto_atTop_mono (Nat.right_le_pair a) tendsto_id
  exact ((hφ.tendsto_atTop.comp hp).eventually hi).mono fun b hb ↦ mem_iUnion.mpr ⟨b, hb⟩

end TopologyByExample.Alpha.Crossed.Strong
