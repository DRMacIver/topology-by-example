/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.Limits
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Recurrence along all infinite subsequences

At each step retain every previous request, add a lower rank when possible,
and also add a high rank whenever a descent reaches the restart threshold.
Along any infinite subsequence, the least rank seen after a cutoff must
be zero. This gives arbitrarily late hits on that subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set

/-- The history of a set strictly below a given level. -/
def cut (B : Set ℕ) (b : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range b).filter (· ∈ B)

theorem mem_cut {B : Set ℕ} {b k : ℕ} : k ∈ cut B b ↔ k < b ∧ k ∈ B := by
  classical
  simp only [cut, Finset.mem_filter, Finset.mem_range]

/-- The rules for passing from the requests before one step to the requests
after adding level `b`. Requests have the form (rank, finite history). -/
structure Follows (η : Rank) (b : ℕ) (S T : Finset Request) : Prop where
  /-- A subsequence can skip this level. -/
  keep : S ⊆ T
  /-- A subsequence can continue with a strictly smaller rank. -/
  descend : ∀ α t, (α, t) ∈ S → α ≠ 0 → ∃ β < α, (β, insert b t) ∈ T
  /-- A high rank remains available as well. -/
  restart : ∀ α t, (α, t) ∈ S → η < α → ∃ β > η, (β, insert b t) ∈ T

/-- Build the next finite set of requests, retaining the lower rank and adding
a second copy at the larger rank whenever the two rows coincide. -/
theorem exists_follows {η σ : Rank} (hlt : η < σ) {N : ℕ} {i : Index}
    (hi : bound N η ≤ i) (S : Finset Request) (P : Request → Prop)
    (hkeep : ∀ a ∈ S, P a)
    (hstep : ∀ a ∈ S, a.1 ≠ 0 → P (lower i a.1, insert i.1 a.2))
    (hreset : ∀ t, P (η, t) → P (σ, t)) :
    ∃ T, Follows η i.1 S T ∧ ∀ a ∈ T, P a := by
  classical
  let down (a : Request) : Request :=
    if a.1 = 0 then a else (lower i a.1, insert i.1 a.2)
  let reset (a : Request) : Request := if a.1 = η then (σ, a.2) else a
  let U := S ∪ S.image down
  let T := U ∪ U.image reset
  have hU : U ⊆ T := Finset.subset_union_left
  have hd (α t) (ha : (α, t) ∈ S) (h : α ≠ 0) :
      (lower i α, insert i.1 t) ∈ U := by
    have he : down (α, t) = (lower i α, insert i.1 t) := ite_eq_right h
    rw [← he]
    exact Finset.mem_union_right _ (Finset.mem_image_of_mem down ha)
  have hpU : ∀ a ∈ U, P a := by
    intro a ha
    rcases Finset.mem_union.mp ha with h | h
    · exact hkeep _ h
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h
    unfold down
    split
    · exact hkeep _ hy
    · exact hstep _ hy (by assumption)
  refine ⟨T, ⟨Finset.Subset.trans Finset.subset_union_left hU, ?_, ?_⟩, ?_⟩
  · intro α t ha h
    exact ⟨lower i α, lower_lt i h, hU (hd _ _ ha h)⟩
  · intro α t ha h
    have hmem := hd _ _ ha (ne_of_gt (lt_of_le_of_lt (show 0 ≤ η from bot_le) h))
    rcases (bound_le_lower hi h).eq_or_lt with he | he
    · rw [← he] at hmem
      have hr : reset (η, insert i.1 t) = (σ, insert i.1 t) := ite_eq_left rfl
      exact ⟨σ, hlt, hr ▸ Finset.mem_union_right U (Finset.mem_image_of_mem reset hmem)⟩
    · exact ⟨_, he, hU hmem⟩
  · intro a ha
    rcases Finset.mem_union.mp ha with h | h
    · exact hpU _ h
    obtain ⟨⟨β, t⟩, hy, rfl⟩ := Finset.mem_image.mp h
    change P (if β = η then (σ, t) else (β, t))
    split
    · subst β
      exact hreset _ (hpU _ hy)
    · exact hpU _ hy

variable {a : ℕ → ℕ} {B : Set ℕ}

private theorem cut_start (ha : StrictMono a) (hB : B ⊆ range a) : cut B (a 0) = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro k hk
  obtain ⟨h, hb⟩ := mem_cut.mp hk
  obtain ⟨m, rfl⟩ := hB hb
  exact (ha.monotone (Nat.zero_le m)).not_gt h

private theorem cut_succ (ha : StrictMono a) (hB : B ⊆ range a) (n : ℕ)
    [Decidable (a n ∈ B)] :
    cut B (a (n + 1)) = if a n ∈ B then insert (a n) (cut B (a n)) else cut B (a n) := by
  ext k
  by_cases hb : k ∈ B
  · obtain ⟨m, rfl⟩ := hB hb
    split
    · simp only [mem_cut, Finset.mem_insert, ha.lt_iff_lt, ha.injective.eq_iff, hb, and_true]
      omega
    · rename_i hn
      have hne : m ≠ n := fun he ↦ hn (he ▸ hb)
      simp only [mem_cut, ha.lt_iff_lt, hb, and_true]
      omega
  · split
    · rename_i hn
      have hne : k ≠ a n := fun he ↦ hb (he.symm ▸ hn)
      simp only [mem_cut, hb, and_false, Finset.mem_insert, hne, or_self]
    · simp only [mem_cut, hb, and_false]

/-- Every infinite subsequence encounters rank zero at infinitely many of
its own levels, with exactly its current history. -/
theorem rank_zero_hits (ha : StrictMono a) (hB : B ⊆ range a) (hinf : B.Infinite)
    {η : Rank} {S : ℕ → Finset Request}
    (hstart : ∃ α > η, (α, ∅) ∈ S 0)
    (hstep : ∀ n, Follows η (a n) (S n) (S (n + 1))) (N : ℕ) :
    ∃ m, N < a m ∧ a m ∈ B ∧ (0, cut B (a m)) ∈ S m := by
  classical
  have high (n : ℕ) : ∃ α > η, (α, cut B (a n)) ∈ S n := by
    induction n with
    | zero =>
      rw [cut_start ha hB]
      exact hstart
    | succ n ih =>
      obtain ⟨α, hα, hmem⟩ := ih
      rw [cut_succ ha hB]
      split
      · exact (hstep n).restart _ _ hmem hα
      · exact ⟨α, hα, (hstep n).keep hmem⟩
  let active := {α : Rank | ∃ n, N < a n ∧ (α, cut B (a n)) ∈ S n}
  have hactive : active.Nonempty := by
    obtain ⟨b, hb, hNb⟩ := hinf.exists_gt N
    obtain ⟨n, rfl⟩ := hB hb
    obtain ⟨α, _, hm⟩ := high n
    exact ⟨α, n, hNb, hm⟩
  obtain ⟨α, ⟨n, hn, hmem⟩, hmin⟩ := wellFounded_lt.has_min active hactive
  have hused : ∃ m, n ≤ m ∧ a m ∈ B ∧ (α, cut B (a m)) ∈ S m := by
    by_contra hnone
    have persist (m : ℕ) (hm : n ≤ m) : (α, cut B (a m)) ∈ S m := by
      induction m, hm using Nat.le_induction with
      | base => exact hmem
      | succ m hm ih =>
        have hskip : a m ∉ B := fun hb ↦ hnone ⟨m, hm, hb, ih⟩
        rw [cut_succ ha hB, ite_eq_right hskip]
        exact (hstep m).keep ih
    obtain ⟨b, hb, hnb⟩ := hinf.exists_gt (a n)
    obtain ⟨m, rfl⟩ := hB hb
    have hm := (ha.lt_iff_lt.mp hnb).le
    exact hnone ⟨m, hm, hb, persist m hm⟩
  obtain ⟨m, hnm, hb, hm⟩ := hused
  have hnm' := hn.trans_le (ha.monotone hnm)
  have hz : α = 0 := by
    by_contra hpos
    obtain ⟨β, hβ, hm'⟩ := (hstep m).descend _ _ hm hpos
    apply hmin β _ hβ
    exact ⟨m + 1, hnm'.trans (ha (Nat.lt_succ_self m)),
      by rw [cut_succ ha hB, ite_eq_left hb]; exact hm'⟩
  subst α
  exact ⟨m, hnm', hb, hm⟩

end TopologyByExample.ParameterizedHL
