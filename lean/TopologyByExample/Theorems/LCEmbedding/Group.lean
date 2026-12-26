/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# Almost height-preserving permutations

At stage `n` a permutation may mix the first `n + 1` blocks arbitrarily. It must preserve
each later block separately. The increasing union of these groups includes all the
transpositions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

/-- A block of size `n` at height `n`. -/
abbrev X := Σ n : ℕ, Fin n

/-- Label for the partition in which all heights up to `n` are identified. -/
def level (n : ℕ) (x : X) : ℕ := max n x.1

/-- A permutation respects the partition at stage `n`. -/
def Stable (n : ℕ) (p : Perm X) : Prop := ∀ x, level n (p x) = level n x

theorem Stable.mono {n m : ℕ} {p : Perm X} (h : Stable n p) (hm : n ≤ m) :
    Stable m p := by
  intro x
  have := h x
  unfold level at *
  omega

/-- The permutations preserving the heights of all but finitely many letters. -/
def group : Subgroup (Perm X) where
  carrier := {p | ∃ n, Stable n p}
  one_mem' := ⟨0, fun _ ↦ rfl⟩
  mul_mem' := by
    rintro p q ⟨n, hp⟩ ⟨m, hq⟩
    exact ⟨max n m, fun x ↦ (hp.mono (le_max_left n m) (q x)).trans
      (hq.mono (le_max_right n m) x)⟩
  inv_mem' := by
    rintro p ⟨n, hp⟩
    refine ⟨n, fun x ↦ ?_⟩
    simpa using (hp (p⁻¹ x)).symm

/-- The group of almost height-preserving permutations. -/
abbrev S := ↥group

/-- The stage-`n` subgroup as a set of permutations. -/
def stage (n : ℕ) : Set S := {p | Stable n p.val}

/-- Permutations preserving every height and fixing the first `n + 1` blocks pointwise. -/
def tail (n : ℕ) : Subgroup S where
  carrier := {p | ∀ x, (p.val x).1 = x.1 ∧ (x.1 ≤ n → p.val x = x)}
  one_mem' := fun _ ↦ ⟨rfl, fun _ ↦ rfl⟩
  mul_mem' := by
    intro p q hp hq x
    refine ⟨((hp (q.val x)).1.trans (hq x).1), fun hx ↦ ?_⟩
    change p.val (q.val x) = x
    rw [(hq x).2 hx, (hp x).2 hx]
  inv_mem' := by
    intro p hp x
    refine ⟨?_, fun hx ↦ ?_⟩
    · simpa using (hp (p.val⁻¹ x)).1.symm
    · change p.val⁻¹ x = x
      exact Perm.inv_eq_iff_eq.mpr ((hp x).2 hx).symm

theorem tail_mono {n m : ℕ} (h : n ≤ m) : tail m ≤ tail n :=
  fun _ hp x ↦ ⟨(hp x).1, fun hx ↦ (hp x).2 (hx.trans h)⟩

theorem tail_le_stage (n : ℕ) : (tail n : Set S) ⊆ stage n := by
  intro p hp x
  unfold level
  rw [(hp x).1]

/-- A permutation respecting the partition preserves the initial segment and acts
height by height on the tail. -/
theorem Stable.cases {n : ℕ} {p : Perm X} (hp : Stable n p) (x : X) :
    ((p x).1 ≤ n ∧ x.1 ≤ n) ∨ (p x).1 = x.1 := by
  have := hp x
  unfold level at this
  omega

/-- Each sufficiently late tail is invariant under conjugation by any given permutation. -/
theorem conj_tail {n : ℕ} {p q : S} (hp : Stable n p.val) (hq : q ∈ tail n) :
    p * q * p⁻¹ ∈ tail n := by
  intro x
  obtain ⟨y, rfl⟩ := p.val.surjective x
  change (p.val (q.val (p.val⁻¹ (p.val y)))).1 = (p.val y).1 ∧
    ((p.val y).1 ≤ n → p.val (q.val (p.val⁻¹ (p.val y))) = p.val y)
  rw [show p.val⁻¹ (p.val y) = y from Perm.inv_eq_iff_eq.mpr rfl]
  by_cases hy : y.1 ≤ n
  · rw [(hq y).2 hy]
    exact ⟨rfl, fun _ ↦ rfl⟩
  have h : (p.val y).1 = y.1 := (hp.cases y).resolve_left (fun he ↦ hy he.2)
  have h' : (p.val (q.val y)).1 = (q.val y).1 :=
    (hp.cases _).resolve_left (fun he ↦ hy ((hq y).1 ▸ he.2))
  rw [h, h', (hq y).1]
  exact ⟨rfl, fun h ↦ (hy h).elim⟩

end TopologyByExample.LCEmbedding
