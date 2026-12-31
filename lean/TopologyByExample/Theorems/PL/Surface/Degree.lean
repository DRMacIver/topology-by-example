/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Rim
public import TopologyByExample.Theorems.PL.Surface.Euler

/-!
# Degrees on the boundary of a shelled disk

Replacing an edge by two edges through another vertex raises the
degree at that vertex by two and preserves all other degrees. Reversing the
operation at a vertex of degree at most two removes it from the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} [DecidableEq V] {a b c : V} {e : Finset V} {A B : Finset (Finset V)}

private theorem degree_insert (he : e ∉ B) (x : V) :
    #(above (insert e B) {x}) = #(above B {x}) + if x ∈ e then 1 else 0 := by
  by_cases hx : x ∈ e
  · have heq : above (insert e B) {x} = insert e (above B {x}) := by
      ext f
      rw [mem_above, mem_insert, mem_insert, mem_above, singleton_subset_iff]
      grind
    rw [heq, ite_eq_left hx, card_insert_of_notMem (fun h ↦ he (mem_above.mp h).1)]
  · have heq : above (insert e B) {x} = above B {x} := by
      ext f
      rw [mem_above, mem_insert, mem_above, singleton_subset_iff]
      grind
    rw [heq, ite_eq_right hx, add_zero]

omit [DecidableEq V] in
private theorem degree_empty (x : V) : #(above (∅ : Finset (Finset V)) {x}) = 0 := by
  refine card_eq_zero.mpr (eq_empty_of_forall_notMem fun e he ↦ ?_)
  exact notMem_empty _ (mem_above.mp he).1

private theorem degree_replace (h : Triple a b c) (he : {a, b} ∉ B)
    (hx : {a, c} ∉ B) (hy : {b, c} ∉ B) (x : V) :
    #(above (insert {a, c} (insert {b, c} B)) {x}) =
      #(above (insert {a, b} B) {x}) + if x = c then 2 else 0 := by
  have hx' : ({a, c} : Finset V) ∉ insert {b, c} B :=
    fun g ↦ (mem_insert.mp g).elim h.ac_bc hx
  rw [degree_insert hx', degree_insert hy, degree_insert he]
  simp only [mem_insert, mem_singleton]
  have hab := h.ab
  have hac := h.ac
  have hbc := h.bc
  grind

variable [Finite V]

private theorem degree_triangle (h : Triple a b c) (x : V) :
    #(above (rim ({{a, b, c}} : Finset (Finset V))) {x}) ≤ 2 := by
  have he : ({a, b} : Finset V) ∉ ({{a, c}, {b, c}} : Finset (Finset V)) := by
    rw [mem_insert, mem_singleton]
    exact not_or.mpr ⟨h.ab_ac, h.ab_bc⟩
  have hx : ({a, c} : Finset V) ∉ ({{b, c}} : Finset (Finset V)) :=
    fun g ↦ h.ac_bc (mem_singleton.mp g)
  rw [rim_triangle h, degree_insert he, degree_insert hx, ← insert_empty_eq,
    degree_insert (notMem_empty _), degree_empty]
  simp only [mem_insert, mem_singleton]
  have hab := h.ab
  have hac := h.ac
  have hbc := h.bc
  grind


omit [DecidableEq V] in
private theorem degree_zero_iff :
    #(above (rim A) {c}) = 0 ↔ {c} ∉ spanned (rim A) := by
  rw [card_eq_zero, ← not_nonempty_iff_eq_empty, mem_spanned, and_iff_right (singleton_nonempty _)]
  exact not_congr ⟨fun ⟨e, he⟩ ↦ ⟨e, mem_above.mp he⟩,
    fun ⟨e, he, hce⟩ ↦ ⟨e, mem_above.mpr ⟨he, hce⟩⟩⟩

private theorem degree_edge (h : Triple a b c) (he : Exposed A {a, b})
    (hc : {c} ∉ spanned A) (x : V) :
    #(above (rim (insert {a, b, c} A)) {x}) =
      #(above (rim A) {x}) + if x = c then 2 else 0 := by
  have hne (u : V) : {u, c} ∉ (rim A).erase {a, b} :=
    fun g ↦ notMem_spanned_of_vertex hc (mem_insert_of_mem (mem_singleton_self _))
      (mem_rim.mp (mem_erase.mp g).2).mem
  rw [rim_edge h he hc,
    degree_replace h (notMem_erase _ _) (hne a) (hne b), insert_erase (mem_rim.mpr he)]

private theorem degree_corner (h : Triple a b c) (hx : Exposed A {a, c})
    (hy : Exposed A {b, c}) (he : {a, b} ∉ spanned A) (x : V) :
    #(above (rim A) {x}) = #(above (rim (insert {a, b, c} A)) {x}) +
      if x = c then 2 else 0 := by
  let B := ((rim A).erase {a, c}).erase {b, c}
  have he' : {a, b} ∉ B := fun g ↦ he (mem_rim.mp (mem_erase.mp (mem_erase.mp g).2).2).mem
  have hx' : {a, c} ∉ B := fun g ↦ notMem_erase _ _ (mem_erase.mp g).2
  have hy' : {b, c} ∉ B := notMem_erase _ _
  have heq : insert {a, c} (insert {b, c} B) = rim A := by
    dsimp only [B]
    rw [insert_erase (mem_erase.mpr ⟨h.ac_bc.symm, mem_rim.mpr hy⟩), insert_erase (mem_rim.mpr hx)]
  rw [rim_corner h hx hy he, ← degree_replace h he' hx' hy', heq]


/-- In a shelled disk no vertex has boundary degree greater than two. -/
theorem Shelling.degree_le_two (hs : Shelling A) (x : V) : #(above (rim A) {x}) ≤ 2 := by
  induction hs with
  | triangle h => exact degree_triangle h x
  | @edge A a b c h _ he hc ih =>
    rw [degree_edge h he hc]
    by_cases hxc : x = c
    · subst x
      have hzero := (degree_zero_iff (A := A) (c := c)).mpr (fun g ↦ hc (boundary_le A g))
      rw [hzero, ite_eq_left rfl]
    · rw [ite_eq_right hxc, add_zero]
      exact ih
  | corner h _ hx hy he ih =>
    rw [degree_corner h hx hy he] at ih
    exact (Nat.le_add_right _ _).trans ih

/-- The vertex at an attached corner becomes internal. -/
theorem Shelling.corner_notMem_boundary (hs : Shelling A) (h : Triple a b c)
    (hx : Exposed A {a, c}) (hy : Exposed A {b, c}) (he : {a, b} ∉ spanned A) :
    {c} ∉ spanned (rim (insert {a, b, c} A)) := by
  rw [← degree_zero_iff]
  have hle := hs.degree_le_two c
  rw [degree_corner h hx hy he, ite_eq_left rfl] at hle
  omega

/-- The edge across which a triangle is attached becomes internal. -/
theorem edge_notMem_boundary (h : Triple a b c) (he : Exposed A {a, b})
    (hc : {c} ∉ spanned A) : {a, b} ∉ spanned (rim (insert {a, b, c} A)) := by
  rintro ⟨_, e, her, hse⟩
  have heq : ({a, b} : Finset V) = e := eq_of_subset_of_card_le hse
    (by rw [(mem_rim.mp her).1, he.1])
  subst e
  rw [rim_edge h he hc, mem_insert, mem_insert] at her
  exact notMem_erase _ _ ((her.resolve_left h.ab_ac).resolve_left h.ab_bc)

end Surface

end TopologyByExample.PL
