/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Scheme
public import TopologyByExample.Theorems.AlphaSums.Nowhere

/-!
# Branches through marked edges

When every marked edge has a further marked edge below it, follow a
shortest route to the next mark. This allows arbitrarily long gaps.
In particular, if every branch has just finitely many marks, the set
of their parents is nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Obstruction

open Games Timing

/-- A nonempty set of marked edges without a terminal mark has a branch
visiting infinitely many marks. -/
theorem infinite_marks {M : Set Edge} (hm : M.Nonempty)
    (hn : ∀ v i, (v, i) ∈ M → ∃ w j, (i :: v) <:+ w ∧ (w, j) ∈ M) :
    ∃ a : ℕ → ℕ, {n | (past a n, a n) ∈ M}.Infinite := by
  classical
  let P (v : List ℕ) (k : ℕ) := ∃ u : List ℕ, u.length = k ∧ ∃ i, (u ++ v, i) ∈ M
  let R v := ∃ k, P v k
  let d v := if h : R v then Nat.find h else 0
  have step (v) (hv : R v) : ∃ i, R (i :: v) ∧ ((v, i) ∈ M ∨ d (i :: v) < d v) := by
    obtain ⟨u, hu, i, hi⟩ := Nat.find_spec hv
    have he : d v = u.length := (dite_eq_left hv).trans hu.symm
    cases u using List.reverseRecOn with
    | nil =>
      obtain ⟨w, j, ⟨t, rfl⟩, hj⟩ := hn v i hi
      exact ⟨i, ⟨t.length, t, rfl, j, hj⟩, .inl hi⟩
    | append_singleton t j =>
      have hp : P (j :: v) t.length := ⟨t, rfl, i, by
        simpa only [List.append_assoc, List.singleton_append] using hi⟩
      have hr : R (j :: v) := ⟨_, hp⟩
      refine ⟨j, hr, .inr ?_⟩
      rw [he, show d (j :: v) = Nat.find hr from dite_eq_left hr, List.length_append]
      exact Nat.lt_succ_of_le (Nat.find_min' hr hp)
  choose! r hr using step
  obtain ⟨a, ha⟩ := follow r
  have h (n) : R (past a n) := by
    induction n with
    | zero =>
      obtain ⟨⟨v, i⟩, hi⟩ := hm
      exact ⟨v.length, v, rfl, i, by rwa [past, List.append_nil]⟩
    | succ n ih =>
      rw [past, ha n]
      exact (hr _ ih).1
  refine ⟨a, fun hf ↦ ?_⟩
  obtain ⟨N, hN⟩ := hf.bddAbove
  let D (n) := d (past a (N + 1 + n))
  have hs (n) : D (n + 1) < D n := by
    let k := N + 1 + n
    have ht : (past a k, a k) ∉ M :=
      fun he ↦ Nat.not_le_of_lt (Nat.lt_add_right n (Nat.lt_succ_self N)) (hN he)
    change d (past a (k + 1)) < d (past a k)
    rw [past, ha k]
    rw [ha k] at ht
    exact (hr _ (h k)).2.resolve_left ht
  have bound (n) : D n + n ≤ D 0 := by
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      have := hs n
      omega
  have := bound (D 0 + 1)
  omega

/-- The parents of the marks must be nowhere dense if every branch
meets the marks only finitely often. -/
theorem parents_nwd (e : ℕ ≃ List ℕ) {M : Set Edge}
    (hf : ∀ a : ℕ → ℕ, {n | (past a n, a n) ∈ M}.Finite) :
    {i | ∃ j, (e i, j) ∈ M} ∈ nwd e := by
  by_contra h
  obtain ⟨v, hv⟩ := (not_mem_nwd e).mp h
  let S := {p : Edge | v <:+ p.1 ∧ p ∈ M}
  have hs : S.Nonempty := by
    obtain ⟨i, ⟨j, hj⟩, hi⟩ := hv v List.suffix_rfl
    exact ⟨(e i, j), hi, hj⟩
  have hn (u i) (he : (u, i) ∈ S) : ∃ w j, (i :: u) <:+ w ∧ (w, j) ∈ S := by
    have hu : v <:+ (i :: u) := he.1.trans ⟨[i], rfl⟩
    obtain ⟨k, ⟨j, hj⟩, hk⟩ := hv (i :: u) hu
    exact ⟨e k, j, hk, hu.trans hk, hj⟩
  obtain ⟨a, ha⟩ := infinite_marks hs hn
  exact ha ((hf a).subset fun _ he ↦ he.2)

end TopologyByExample.Alpha.Obstruction
