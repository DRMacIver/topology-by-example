/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Basic.Countable.Basic
import Mathlib.Basic.Denumerable
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Set.Finite.Range

/-!
# Coding sets of row labels

In row `i`, use countably many copies of every subset of `Fin i` and of a blank.
For each subset reserve copy zero for a single hit. The other copies supply
infinitely many points with the same initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.RowGraphs

/-- Two selections on each set of rows, with a common code for all earlier row labels. -/
structure Coding where
  /-- Points available outside all selections. -/
  blank : Set (ℕ × ℕ)
  /-- Points available for single hits. -/
  reserved : Set (ℕ × ℕ)
  /-- The set of labels read at a point. -/
  code : (ℕ × ℕ) → Set ℕ
  /-- Points chosen for a hit on each specified row. -/
  hits : Set ℕ → Set (ℕ × ℕ)
  /-- Points chosen for infinitely many hits on each specified row. -/
  many : Set ℕ → Set (ℕ × ℕ)
  /-- Only finitely many points in a row are reserved. -/
  finite_reserved : ∀ i, ({z : ℕ × ℕ | z.1 = i} ∩ reserved).Finite
  /-- Every row contains infinitely many blanks. -/
  infinite_blank : ∀ i, ({z : ℕ × ℕ | z.1 = i} ∩ blank).Infinite
  /-- The first selection meets each specified row. -/
  hit : ∀ Q, ∀ i ∈ Q, ({z : ℕ × ℕ | z.1 = i} ∩ hits Q).Nonempty
  /-- The second selection meets each specified row infinitely often. -/
  often : ∀ Q, ∀ i ∈ Q, ({z : ℕ × ℕ | z.1 = i} ∩ many Q).Infinite
  /-- The first selection uses only reserved points. -/
  in_reserved : ∀ Q, hits Q ⊆ reserved
  /-- Both selections avoid all blanks. -/
  not_blank : ∀ Q, Disjoint (many Q ∪ hits Q) blank
  /-- Each selected point is on a specified row and records the earlier specified rows. -/
  agrees : ∀ Q, ∀ z ∈ many Q ∪ hits Q, z.1 ∈ Q ∧ ∀ j < z.1, (j ∈ code z ↔ j ∈ Q)

/-- The two selections and the blank points can be arranged simultaneously on all rows. -/
theorem exists_coding : Nonempty Coding := by
  let e (i : ℕ) : ℕ ≃ Option (Set (Fin i)) × ℕ := Classical.choice inferInstance
  let initial (Q : Set ℕ) (i : ℕ) : Set (Fin i) := {j | j.val ∈ Q}
  let blank : Set (ℕ × ℕ) := {z | (e z.1 z.2).1 = none}
  let reserved : Set (ℕ × ℕ) := {z | ∃ u, e z.1 z.2 = (some u, 0)}
  let selected (Q : Set ℕ) : Set (ℕ × ℕ) :=
    {z | z.1 ∈ Q ∧ (e z.1 z.2).1 = some (initial Q z.1)}
  have copies (i : ℕ) (u : Option (Set (Fin i))) (A : Set (ℕ × ℕ))
      (h : ∀ k, (e i k).1 = u → (e i k).2 ≠ 0 → (i, k) ∈ A) :
      ({z : ℕ × ℕ | z.1 = i} ∩ A).Infinite := by
    refine infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (i, (e i).symm (u, n + 1))) ?_ ?_
    · intro m n hmn
      exact Nat.succ.inj (congrArg Prod.snd ((e i).symm.injective (congrArg Prod.snd hmn)))
    · intro n
      refine ⟨rfl, h _ ?_ ?_⟩
      · exact congrArg Prod.fst ((e i).apply_symm_apply (u, n + 1))
      · rw [Equiv.apply_symm_apply]
        exact Nat.succ_ne_zero n
  refine ⟨{
    blank := blank
    reserved := reserved
    code := fun z ↦ Fin.val '' (e z.1 z.2).1.getD ∅
    hits := fun Q ↦ selected Q ∩ reserved
    many := fun Q ↦ selected Q \ reserved
    finite_reserved := ?_
    infinite_blank := fun i ↦ copies i none blank fun _ hk _ ↦ hk
    hit := ?_
    often := ?_
    in_reserved := fun _ ↦ inter_subset_right
    not_blank := ?_
    agrees := ?_
  }⟩
  · intro i
    apply (finite_range fun u : Set (Fin i) ↦ (i, (e i).symm (some u, 0))).subset
    rintro ⟨j, k⟩ ⟨(rfl : j = i), u, hu⟩
    exact ⟨u, Prod.ext rfl ((e j).symm_apply_eq.mpr hu.symm)⟩
  · intro Q i hi
    have h := (e i).apply_symm_apply (some (initial Q i), 0)
    exact ⟨(i, (e i).symm (some (initial Q i), 0)), rfl,
      ⟨hi, congrArg Prod.fst h⟩, initial Q i, h⟩
  · intro Q i hi
    apply copies i (some (initial Q i))
    rintro k hk hn
    refine ⟨⟨hi, hk⟩, ?_⟩
    rintro ⟨u, hu⟩
    exact hn (congrArg Prod.snd hu)
  · intro Q
    rw [sdiff_union_inter]
    exact disjoint_left.mpr fun _ hz hb ↦ Option.some_ne_none _ (hz.2.symm.trans hb)
  · intro Q
    rw [sdiff_union_inter]
    intro z hz
    refine ⟨hz.1, fun j hj ↦ ?_⟩
    rw [hz.2]
    exact ⟨fun ⟨k, hk, he⟩ ↦ he ▸ (show k.val ∈ Q from hk), fun hjQ ↦ ⟨⟨j, hj⟩, hjQ, rfl⟩⟩

end TopologyByExample.Alpha.RowGraphs
