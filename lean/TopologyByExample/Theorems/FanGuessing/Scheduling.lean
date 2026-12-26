/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Guessing

/-!
# Meeting many dense sets with few candidates

Let `R` be a preorder on the natural numbers. We think of `n` as the node with number `n` of a
countable tree. A set `y` *steps* from `n` to `m` if each number below `n` has an extension below
`m` which is above a member of `y` below `m`. A *chain* at `k` for `y` consists of `k` such steps
which start after `k`. Let `N k` be its end.

Suppose that the part of `y` below `n` belongs to a finite set `V n` of candidates, for all `n`. We
construct an increasing sequence which passes above a member of every such `y` which has the
proposed chains at infinitely many `k` with fewer than `k` candidates below `N k`. At each time we
serve a set `y` for which the end of the step is as early as possible. If `y` is not served, then
the `k` steps of its chain are delayed by `k` services with an end below `N k`. Each of them serves
a new candidate below `N k`, which is impossible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

variable {R : ℕ → ℕ → Prop} {H : ℕ → ℕ → Prop} {y z : Set ℕ} {n m k : ℕ}

/-- Each number below `n` has a high extension below `m` which is above a member of `y`. -/
@[expose] def StepsTo (R H : ℕ → ℕ → Prop) (y : Set ℕ) (n m : ℕ) : Prop :=
  n < m ∧ ∀ u < n, ∃ v < m, R u v ∧ H n v ∧ ∃ a < m, a ∈ y ∧ R a v

/-- The numbers `c 0, …, c k` form a chain of `k` steps for `y`, which starts after `k`. -/
@[expose] def IsChain (R H : ℕ → ℕ → Prop) (y : Set ℕ) (k : ℕ) (c : ℕ → ℕ) : Prop :=
  k ≤ c 0 ∧ ∀ i < k, StepsTo R H y (c i) (c (i + 1))

/-- The members of a chain increase. -/
theorem IsChain.le {c : ℕ → ℕ} (h : IsChain R H y k c) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ k) :
    c i ≤ c j := by
  induction j, hij using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih => exact (ih (by omega)).trans (h.2 j (by omega)).1.le

/-- A chain depends only on the part of the set below its end. -/
theorem IsChain.congr {c : ℕ → ℕ} (h : IsChain R H y k c) (he : part y (c k) = part z (c k)) :
    IsChain R H z k c := by
  refine ⟨h.1, fun i hi ↦ ⟨(h.2 i hi).1, fun u hu ↦ ?_⟩⟩
  obtain ⟨v, hv, h₁, h₂, a, ha, hay, h₃⟩ := (h.2 i hi).2 u hu
  exact ⟨v, hv, h₁, h₂, a, ha, (mem_part.mp (he ▸ mem_part.mpr
    ⟨ha.trans_le (h.le hi le_rfl), hay⟩)).2, h₃⟩

/-- A dense set has a chain at each `k`. -/
theorem exists_isChain (h : ∀ n u, ∃ v, R u v ∧ H n v ∧ ∃ a ∈ y, R a v) (k : ℕ) :
    ∃ c, IsChain R H y k c := by
  have hs (n : ℕ) : ∃ m, StepsTo R H y n m := by
    choose v h₁ h₂ a ha h₃ using h n
    refine ⟨(Finset.range n).sup (fun u ↦ max (v u) (a u)) + n + 1, by omega, fun u hu ↦ ?_⟩
    have := Finset.le_sup (f := fun u ↦ max (v u) (a u)) (Finset.mem_range.mpr hu)
    exact ⟨v u, by omega, h₁ u, h₂ u, a u, by omega, ha u, h₃ u⟩
  choose f hf using hs
  exact ⟨fun i ↦ f^[i] k, le_rfl, fun i _ ↦ by
    simp only [Function.iterate_succ_apply']
    exact hf _⟩

/-! ### The schedule -/

/-- The number `p` is above a member of `y` below `l`. -/
private def Served (R : ℕ → ℕ → Prop) (y : Set ℕ) (s : ℕ × ℕ) : Prop :=
  ∃ a < s.1, a ∈ y ∧ R a s.2

/-- The step from `n` to `m` can still be made for some set which is not yet served. -/
private def Wish (R H : ℕ → ℕ → Prop) (C : Set (Set ℕ)) (c : ℕ → ℕ → ℕ) (s : ℕ × ℕ) (m : ℕ) :
    Prop :=
  ∃ y ∈ C, ¬ Served R y s ∧ ∃ k, IsChain R H y k (c k) ∧ ∃ i < k, s.1 ≤ c k i ∧ c k (i + 1) = m

/-- One move of the schedule. -/
private def Move (R H : ℕ → ℕ → Prop) (C : Set (Set ℕ)) (c : ℕ → ℕ → ℕ) (s t : ℕ × ℕ) : Prop :=
  s.1 < t.1 ∧ t.2 < t.1 ∧ R s.2 t.2 ∧ (∃ n ≥ s.1, H n t.2) ∧
    ((∃ m, Wish R H C c s m) → (∀ m, Wish R H C c s m → t.1 ≤ m) ∧
      ∃ y ∈ C, ¬ Served R y s ∧ Served R y t)

private theorem exists_move {C : Set (Set ℕ)} {c : ℕ → ℕ → ℕ}
    (hH : ∀ n u, ∃ v, R u v ∧ H n v) {s : ℕ × ℕ} (hs : s.2 < s.1) : ∃ t, Move R H C c s t := by
  classical
  by_cases hw : ∃ m, Wish R H C c s m
  · obtain ⟨y, hy, hn, k, hk, i, hi, hl, he⟩ := Nat.find_spec hw
    obtain ⟨hlt, h⟩ := hk.2 i hi
    obtain ⟨v, hv, h₁, h₂, a, ha, hay, h₃⟩ := h s.2 (hs.trans_le hl)
    rw [he] at hlt hv ha
    exact ⟨(Nat.find hw, v), hl.trans_lt hlt, hv, h₁, ⟨_, hl, h₂⟩, fun _ ↦
      ⟨fun m hm ↦ Nat.find_min' hw hm, y, hy, hn, a, ha, hay, h₃⟩⟩
  · obtain ⟨v, h₁, h₂⟩ := hH s.1 s.2
    exact ⟨(max s.1 v + 1, v), by simp only; omega, by simp only; omega, h₁, ⟨_, le_rfl, h₂⟩,
      fun h ↦ (hw h).elim⟩

/-- **The scheduling lemma.** If the sets in `C` have few parts, then some increasing sequence of
high numbers passes above a member of every set in `C` with chains at infinitely many `k`. -/
theorem exists_schedule (hR : ∀ {a b d}, R a b → R b d → R a d) (hH : ∀ n u, ∃ v, R u v ∧ H n v)
    (V : ℕ → Finset (Finset ℕ)) (c : ℕ → ℕ → ℕ) (p : ℕ) :
    ∃ b : ℕ → ℕ, b 0 = p ∧ (∀ j, R (b j) (b (j + 1))) ∧ (∀ n, ∃ j, ∃ n' ≥ n, H n' (b j)) ∧
      ∀ y, (∀ n, part y n ∈ V n) → (∃ᶠ k in atTop, IsChain R H y k (c k) ∧ #(V (c k k)) < k) →
        ∃ j, ∃ a ∈ y, R a (b j) := by
  classical
  let C : Set (Set ℕ) := {y | ∀ n, part y n ∈ V n}
  choose! f hf using fun (s : ℕ × ℕ) (hs : s.2 < s.1) ↦
    exists_move (R := R) (H := H) (C := C) (c := c) hH hs
  let st (j : ℕ) : ℕ × ℕ := f^[j] (p + 1, p)
  have hst (j : ℕ) : (st j).2 < (st j).1 ∧ Move R H C c (st j) (st (j + 1)) := by
    have key (j : ℕ) (h : (st j).2 < (st j).1) : Move R H C c (st j) (st (j + 1)) := by
      simp only [st, Function.iterate_succ_apply'] at h ⊢
      exact hf _ h
    induction j with
    | zero => exact ⟨Nat.lt_succ_self p, key 0 (Nat.lt_succ_self p)⟩
    | succ j ih => exact ⟨ih.2.2.1, key _ ih.2.2.1⟩
  have hmono : StrictMono fun j ↦ (st j).1 := strictMono_nat_of_lt_succ fun j ↦ (hst j).2.1
  refine ⟨fun j ↦ (st j).2, rfl, fun j ↦ (hst j).2.2.2.1, fun n ↦ ?_, fun y hy hfr ↦ ?_⟩
  · obtain ⟨n', hn', h⟩ := (hst n).2.2.2.2.1
    exact ⟨n + 1, n', (hmono.le_apply (x := n)).trans hn', h⟩
  obtain ⟨k, ⟨hk, hcard⟩, hpk⟩ := (hfr.and_eventually (eventually_ge_atTop (p + 1))).exists
  by_contra! hno
  have hns (j : ℕ) : ¬ Served R y (st j) := fun ⟨a, _, hay, h⟩ ↦ hno j a hay h
  -- the first `k` moves end before the members of the chain
  have hw (j : ℕ) (hj : j < k) (hle : (st j).1 ≤ c k j) : Wish R H C c (st j) (c k (j + 1)) :=
    ⟨y, hy, hns j, k, hk, j, hj, hle, rfl⟩
  have hle (j : ℕ) (hj : j ≤ k) : (st j).1 ≤ c k j := by
    induction j with
    | zero => exact hpk.trans hk.1
    | succ j ih =>
      have h := hw j hj (ih (by omega))
      exact ((hst j).2.2.2.2.2 ⟨_, h⟩).1 _ h
  -- each of them serves a new candidate
  let S (j : ℕ) : Finset (Finset ℕ) :=
    {s ∈ V (c k k) | ∃ x ∈ C, part x (c k k) = s ∧ Served R x (st j)}
  have hS (j : ℕ) (hj : j ≤ k) : j ≤ #(S j) := by
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih =>
      refine (ih (by omega)).trans_lt (Finset.card_lt_card ⟨fun s hs ↦ ?_, fun hsub ↦ ?_⟩)
      · obtain ⟨hsV, x, hx, hxs, a, ha, hax, h⟩ := Finset.mem_filter.mp hs
        exact Finset.mem_filter.mpr ⟨hsV, x, hx, hxs, a, ha.trans (hst j).2.1, hax,
          hR h (hst j).2.2.2.1⟩
      · obtain ⟨x, hx, hxn, hxs⟩ :=
          ((hst j).2.2.2.2.2 ⟨_, hw j hj (hle j (by omega))⟩).2
        obtain ⟨-, x', hx', he, a, ha, hax, h⟩ :=
          Finset.mem_filter.mp (hsub (Finset.mem_filter.mpr ⟨hx _, x, hx, rfl, hxs⟩))
        have hak : a < c k k := ha.trans_le ((hle j (by omega)).trans (hk.le (by omega) le_rfl))
        exact hxn ⟨a, ha, (mem_part.mp (he ▸ mem_part.mpr ⟨hak, hax⟩)).2, h⟩
  exact absurd ((hS k le_rfl).trans (Finset.card_filter_le _ _)) (not_le.mpr hcard)

end TopologyByExample.Capturing
