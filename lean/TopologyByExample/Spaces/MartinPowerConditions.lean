/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerCodes

/-!
# The order on finite partial matchings

The active coordinates share a finite set of realised pairs.
Extending a condition protects every old coordinate up to the
current level. One distinguished coordinate is always active.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.MartinPower

variable {D E I : Type} (Q : I → Slot D E) (r : I)

open Classical in
/-- The three local extensions required to build a simultaneous matching. -/
structure Flexible : Prop where
  activate : ∀ i, i ≠ r → ∀ (K : Finset (D × E)) x, (Q r).Fits x K → ∃ y, (Q i).Fits y K
  forward : ∀ (n : ℕ) (K : Finset (D × E)) (F : Finset I), r ∈ F →
    ∀ x : ∀ i, (Q i).State, (∀ i ∈ F, (Q i).Fits (x i) K) →
    ∀ d, ∃ e, ∀ i ∈ F, (Q i).Extends n (x i) (insert (d, e) K)
  backward : ∀ (n : ℕ) (K : Finset (D × E)) (F : Finset I), r ∈ F →
    ∀ x : ∀ i, (Q i).State, (∀ i ∈ F, (Q i).Fits (x i) K) →
    ∀ e, ∃ d, ∀ i ∈ F, (Q i).Extends n (x i) (insert (d, e) K)

/-- Finite active coordinates and a common matching at a specified precision. -/
structure Condition where
  /-- Current level of agreement. -/
  level : ℕ
  /-- Pairs already realised. -/
  pairs : Finset (D × E)
  /-- Coordinates used so far. -/
  active : Finset I
  root : r ∈ active
  /-- Only entries in the active set matter. -/
  code : I → Code D E
  valid : ∀ i ∈ active, (Q i).Fits ((Q i).decode (code i)) pairs

namespace Condition

instance : Nonempty (Condition Q r) :=
  ⟨⟨0, ∅, {r}, Finset.mem_singleton_self _, fun _ ↦ [],
    fun _ _ _ h ↦ False.elim (Finset.notMem_empty _ h)⟩⟩

variable {Q r}

/-- The current realisation at one coordinate. -/
noncomputable def state (p : Condition Q r) (i : I) : (Q i).State :=
  (Q i).decode (p.code i)

instance : Preorder (Condition Q r) where
  le p q := p.level ≤ q.level ∧ p.pairs ⊆ q.pairs ∧ p.active ⊆ q.active ∧
    ∀ i ∈ p.active, (Q i).agree p.level (p.state i) (q.state i)
  le_refl p := ⟨le_rfl, Finset.Subset.refl _, Finset.Subset.refl _, fun i _ ↦ (Q i).refl _ _⟩
  le_trans _ _ _ h g :=
    ⟨h.1.trans g.1, h.2.1.trans g.2.1, h.2.2.1.trans g.2.2.1,
      fun i hi ↦ (Q i).trans (h.2.2.2 i hi)
        ((Q i).mono h.1 (g.2.2.2 i (h.2.2.1 hi)))⟩

variable (p : Condition Q r)

theorem higher (n : ℕ) : ∃ q ≥ p, n ≤ q.level := by
  refine ⟨{ p with level := max p.level n }, ?_, le_max_right _ _⟩
  exact ⟨le_max_left _ _, Finset.Subset.refl _, Finset.Subset.refl _,
    fun i _ ↦ (Q i).refl _ _⟩

open Classical in
theorem match_pair (a : D × E)
    (h : ∀ i ∈ p.active, (Q i).Extends p.level (p.state i) (insert a p.pairs)) :
    ∃ q ≥ p, a ∈ q.pairs := by
  refine ⟨{ p with pairs := insert a p.pairs
                   code := fun i ↦ (p.level, insert a p.pairs) :: p.code i
                   valid := fun i hi ↦ ((Q i).step (h i hi)).2 },
    ?_, Finset.mem_insert_self _ _⟩
  exact ⟨le_rfl, Finset.subset_insert _ _, Finset.Subset.refl _,
    fun i hi ↦ ((Q i).step (h i hi)).1⟩

theorem add (hf : Flexible Q r) (i : I) : ∃ q ≥ p, i ∈ q.active := by
  classical
  by_cases hi : i ∈ p.active
  · exact ⟨p, le_rfl, hi⟩
  obtain ⟨y, hy⟩ := hf.activate i (fun e ↦ hi (e.symm ▸ p.root)) p.pairs _ (p.valid r p.root)
  have hy' : (Q i).Extends 0 (p.state i) p.pairs := ⟨y, (Q i).zero _ _, hy⟩
  let c (j : I) := if j = i then (0, p.pairs) :: p.code i else p.code j
  have hc (j : I) (hj : j ∈ p.active) : c j = p.code j :=
    ite_eq_right fun e : j = i ↦ hi (e ▸ hj)
  have hv (j : I) (hj : j ∈ insert i p.active) : (Q j).Fits ((Q j).decode (c j)) p.pairs := by
    rcases Finset.mem_insert.mp hj with rfl | hj
    · simpa only [c, ite_true] using ((Q j).step hy').2
    · rw [hc _ hj]
      exact p.valid _ hj
  refine ⟨⟨p.level, p.pairs, insert i p.active, Finset.mem_insert_of_mem p.root, c, hv⟩,
    ?_, Finset.mem_insert_self _ _⟩
  refine ⟨le_rfl, Finset.Subset.refl _, Finset.subset_insert _ _, fun j hj ↦ ?_⟩
  change (Q j).agree _ _ ((Q j).decode (c j))
  rw [hc j hj]
  exact (Q j).refl _ _

end Condition

end TopologyByExample.MartinPower
