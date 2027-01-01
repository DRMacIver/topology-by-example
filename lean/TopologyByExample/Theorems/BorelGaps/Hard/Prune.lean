/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Hard.Paths
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Logic.Equiv.List

/-!
# Pruning a tree with finite-to-one labels

Assign countably many successors to each node in such a way that
all assigned labels are distinct simultaneously. The induced pruning
respects predecessors and carries precisely the branches of the
original tree to branches of its image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

namespace Direct.Hard

open Function

variable {X : Type} {d : List ℕ → X}

private theorem disjoint_children (hd : ∀ x, (d ⁻¹' {x}).Finite) :
    ∃ r : List ℕ → ℕ → ℕ, (∀ s i, d (r s i :: s) ≠ d []) ∧
      ∀ s t i j, d (r s i :: s) = d (r t j :: t) → s = t ∧ i = j := by
  let Y (s : List ℕ) := range fun i ↦ d (i :: s)
  have hy (s) : (Y s).Infinite := by
    intro hf
    apply infinite_range_of_injective (f := fun i : ℕ ↦ i :: s)
      (by intro i j h; exact (List.cons.inj h).1)
    exact (hf.preimage' (f := d) (fun x _ ↦ hd x)).subset
      (range_subset_iff.mpr fun _ ↦ mem_range_self _)
  obtain ⟨e⟩ : Nonempty ((List ℕ × ℕ) ≃ ℕ) := nonempty_equiv_of_countable
  obtain ⟨u, hu, hm⟩ := choose_distinct (fun n ↦ Y (e.symm n).1 \ {d []})
    fun n ↦ (hy _).sdiff (finite_singleton _)
  have he (s i) : u (e (s, i)) ∈ Y s \ {d []} := by
    simpa only [e.symm_apply_apply] using hm (e (s, i))
  choose r hr using fun s i ↦ (he s i).1
  change ∀ s i, d (r s i :: s) = u (e (s, i)) at hr
  refine ⟨r, fun s i ↦ ?_, fun s t i j h ↦ ?_⟩
  · rw [hr]
    exact (he s i).2
  rw [hr, hr] at h
  exact Prod.mk.inj (e.injective (hu h))

/-- Choose successors separately at each image node. -/
@[expose] public def prune (r : List ℕ → ℕ → ℕ) : List ℕ → List ℕ
  | [] => []
  | m :: s => r (prune r s) m :: prune r s

/-- After passing to infinitely many successors at each node no label
is used twice. -/
public theorem injective_pruning (hd : ∀ x, (d ⁻¹' {x}).Finite) :
    ∃ r, Injective (d ∘ prune r) := by
  obtain ⟨r, hr, hs⟩ := disjoint_children hd
  refine ⟨r, ?_⟩
  intro s t
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => exact fun _ ↦ rfl
    | cons j t => exact fun h ↦ (hr _ j h.symm).elim
  | cons i s ih =>
    cases t with
    | nil => exact fun h ↦ (hr _ i h).elim
    | cons j t =>
      intro h
      obtain ⟨he, he'⟩ := hs (prune r s) (prune r t) i j h
      exact congr_arg₂ List.cons he' (ih (congrArg d he))

variable (r : List ℕ → ℕ → ℕ)

/-- All images of prefixes are the prefixes of one branch. -/
public theorem prune_branch (p : ℕ → ℕ) : ∃ q, ∀ n, prune r (node p n) = node q n := by
  refine ⟨fun n ↦ r (prune r (node p n)) (p n), ?_⟩
  intro n
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg (List.cons _) ih

/-- Pruning carries a parent-closed tree to a parent-closed tree. -/
public theorem prune_tree {T : Set (List ℕ)} (ht : ∀ s i, i :: s ∈ T → s ∈ T) :
    ∀ s i, i :: s ∈ prune r '' T → s ∈ prune r '' T := by
  rintro s i ⟨(_ | ⟨j, t⟩), hm, he⟩
  · contradiction
  exact ⟨t, ht t j hm, (List.cons.inj he).2⟩

/-- A branch of the pruned image lifts to a branch in the original tree. -/
public theorem lift_branch (hi : Injective (prune r)) {T : Set (List ℕ)}
    (h : ∃ p, ∀ n, node p n ∈ prune r '' T) : ∃ q, ∀ n, node q n ∈ T := by
  obtain ⟨p, hp⟩ := h
  choose s hs he using hp
  have ht (n) : ∃ i, s (n + 1) = i :: s n := by
    have h := he (n + 1)
    generalize s (n + 1) = v at h ⊢
    cases v with
    | nil => simp [prune, node] at h
    | cons i t =>
      refine ⟨i, congrArg (List.cons i) (hi ?_)⟩
      exact (List.cons.inj h).2.trans (he n).symm
  choose q hq using ht
  have he' (n) : s n = node q n := by
    induction n with
    | zero => exact hi (he 0)
    | succ n ih => exact (hq n).trans (congrArg (List.cons _) ih)
  exact ⟨q, fun n ↦ he' n ▸ hs n⟩

end Direct.Hard

end TopologyByExample.Alpha.Transversal.Separation
