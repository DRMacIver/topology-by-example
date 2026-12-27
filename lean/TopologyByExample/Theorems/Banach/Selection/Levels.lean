/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Closure
import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.WellFounded
import Mathlib.SetTheory.Cardinal.Order

/-!
# Point-finite open families from increasing levels

Suppose sets with each fixed label grow with the level. At a given
point, passage to the next level may capture closures even for unions
over arbitrary labels. There is a countably indexed point-finite family
of open sets covering all such points. Within each level the pieces
have pairwise disjoint open domains with labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X] {s : Set X}

/-- A point-finite family of levels, covering the points where
closures of arbitrary subunions are captured at the next level. -/
theorem exists_pointFinite_levels {U : ℕ → ι → Set X} (ho : ∀ n i, IsOpen (U n i))
    (hm : ∀ i, Monotone fun n ↦ U n i) (hc : ∀ x, ∃ i n, x ∈ U n i)
    (hcl : ∀ x ∈ s, ∀ (n : ℕ) (J : Set ι),
      x ∈ closure (⋃ i ∈ J, U n i) → x ∈ ⋃ i ∈ J, U (n + 1) i) :
    ∃ V : ℕ → ι → Set X, (∀ n i, IsOpen (V n i)) ∧ (∀ n i, V n i ⊆ U n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (V n i) (V n j)) ∧
      (∀ x, {n | x ∈ ⋃ i, V n i}.Finite) ∧ s ⊆ ⋃ n, ⋃ i, V n i := by
  classical
  obtain ⟨_, wf⟩ := exists_wellFoundedLT ι
  have least (x : X) : ∃ i n, x ∈ U n i ∧
      (∀ j < i, ∀ k, x ∉ U k j) ∧ ∀ k < n, x ∉ U k i := by
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | ∃ n, x ∈ U n i} (hc x)
    change ∃ n, x ∈ U n i at hi
    exact ⟨i, Nat.find hi, Nat.find_spec hi, fun j hj k hk ↦ hmin j ⟨k, hk⟩ hj,
      fun _ hk ↦ Nat.find_min hi hk⟩
  let A (n : ℕ) (i : ι) := ⋃ j ∈ Iio i, U n j
  let B (n : ℕ) (i : ι) := if 2 ≤ n then U (n - 2) i else ∅
  let V (n : ℕ) (i : ι) := (U n i \ closure (A n i)) \ closure (B n i)
  have hsub (n : ℕ) (i : ι) : V n i ⊆ U n i := fun _ h ↦ h.1.1
  have hmiss (n : ℕ) {i j : ι} (hij : i < j) {x : X} (hx : x ∈ V n j) :
      x ∉ U n i :=
    fun h ↦ hx.1.2 (subset_closure (mem_iUnion₂.mpr ⟨i, hij, h⟩))
  refine ⟨V, fun n i ↦ ((ho n i).sdiff isClosed_closure).sdiff isClosed_closure,
    hsub, ?_, ?_, ?_⟩
  · intro n i j hij
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hmiss n h hj (hsub _ _ hi)
    · exact hmiss n h hi (hsub _ _ hj)
  · intro x
    obtain ⟨i, n, hx, hmin, _⟩ := least x
    apply (finite_Iio (n + 2)).subset
    intro k hk
    obtain ⟨j, hj⟩ := mem_iUnion.mp hk
    change k < n + 2
    by_contra! h
    rcases lt_trichotomy j i with hji | rfl | hij
    · exact hmin j hji k (hsub _ _ hj)
    · apply hj.2
      apply subset_closure
      unfold B
      rw [ite_eq_left (show 2 ≤ k by omega)]
      exact hm _ (show n ≤ k - 2 by omega) hx
    · exact hmiss k hij hj (hm i (show n ≤ k by omega) hx)
  · intro x hs
    obtain ⟨i, n, hx, hmin, hn⟩ := least x
    refine mem_iUnion₂.mpr ⟨n, i, ⟨hx, ?_⟩, ?_⟩
    · intro he
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcl x hs n (Iio i) he)
      exact hmin j hj _ hxj
    · unfold B
      split
      · intro he
        have he' := hcl x hs (n - 2) {i}
        simp only [biUnion_singleton] at he'
        exact hn _ (by omega) (he' he)
      · simp

end TopologyByExample.Banach
