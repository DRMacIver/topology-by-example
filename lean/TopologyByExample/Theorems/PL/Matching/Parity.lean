/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Counting
public import TopologyByExample.Theorems.PL.Surface.Triangles
public import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.BigOperators.Group.Finset.Lemmas

/-!
# Parity of the exposed boundary of a family of triangles

Every triangle contributes zero or two incidences at a given vertex. Each internal edge
is counted twice. Thus every boundary vertex has even degree and every cut of the vertex
set meets the boundary in an even number of edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} {A B : Finset (Finset V)} {e t : Finset V}

private theorem even_filter_one {ι : Type*} {s : Finset ι} (f : ι → ℕ)
    (hf : ∀ i ∈ s, f i ≤ 2) (hs : Even (∑ i ∈ s, f i)) :
    Even #{i ∈ s | f i = 1} := by
  rw [Nat.even_iff, sum_nat_mod] at hs
  have he (i : ι) (hi : i ∈ s) : f i % 2 = if f i = 1 then 1 else 0 := by
    have := hf i hi
    split <;> omega
  rw [sum_congr rfl he, ← sum_filter, sum_const, Nat.nsmul_eq_mul, mul_one] at hs
  exact Nat.even_iff.mpr hs

private theorem even_triangle_incidence (ht : t.card = 3) (v : V) :
    Even #(above (t.powersetCard 2) {v}) := by
  classical
  have hc := card_filter_add_card_filter_not (s := t.powersetCard 2) (fun e ↦ v ∈ e)
  have h₁ : {e ∈ t.powersetCard 2 | v ∈ e} = above (t.powersetCard 2) {v} := by
    ext e
    rw [mem_filter, mem_above, singleton_subset_iff]
  have h₂ : {e ∈ t.powersetCard 2 | v ∉ e} = (t.erase v).powersetCard 2 := by
    ext e
    rw [mem_filter, mem_powersetCard, mem_powersetCard, subset_erase, and_right_comm]
  rw [h₁, h₂, card_powersetCard, card_powersetCard, ht] at hc
  rw [Nat.even_iff]
  by_cases hv : v ∈ t
  · rw [card_erase_of_mem hv, ht] at hc
    change _ + 1 = 3 at hc
    omega
  · rw [erase_eq_of_notMem hv, ht] at hc
    change _ + 3 = 3 at hc
    omega

private theorem below_above_eq_above_below (A : Finset (Finset V)) (s t : Finset V) :
    below (above A s) t = above (below A t) s := by
  ext e
  rw [mem_below, mem_above, mem_above, mem_below, and_right_comm]

variable [Finite V]

/-- Every vertex has even degree on the exposed boundary of a thin family of triangles. -/
theorem even_rim_degree (hA : Triangles A) (hthin : Thin A) (v : V) :
    Even #(above (rim A) {v}) := by
  let E := above (cells (spanned A) 2) {v}
  have he : Even (∑ e ∈ E, #(above A e)) := by
    rw [sum_above_eq_sum_below]
    refine even_sum _ fun t ht ↦ ?_
    have htK := (mem_cells.mp (hA.subset_cells ht)).1
    rw [below_above_eq_above_below, below_eq_powersetCard htK (by decide)]
    exact even_triangle_incidence (hA t ht) v
  have hf (e : Finset V) (he : e ∈ E) : #(above A e) ≤ 2 :=
    hthin e (mem_cells.mp (mem_above.mp he).1).2
  have hr : above (rim A) {v} = {e ∈ E | #(above A e) = 1} := by
    ext e
    rw [mem_above, rim, mem_filter, mem_filter, mem_above, and_right_comm]
  rw [hr]
  exact even_filter_one _ hf he

/-- A cut of the vertex set meets an exposed boundary evenly. Vertices are represented
by their singleton faces. -/
theorem even_rim_cut (hA : Triangles A) (hthin : Thin A)
    (hB : ∀ p ∈ B, p.card = 1) :
    Even #{e ∈ rim A | #(below B e) = 1} := by
  have he : Even (∑ e ∈ rim A, #(below B e)) := by
    rw [← sum_above_eq_sum_below]
    refine even_sum _ fun p hp ↦ ?_
    obtain ⟨v, rfl⟩ := card_eq_one.mp (hB p hp)
    exact even_rim_degree hA hthin v
  refine even_filter_one _ ?_ he
  intro e he'
  have hsub : below B e ⊆ e.powersetCard 1 := by
    intro p hp
    obtain ⟨hpB, hpe⟩ := mem_below.mp hp
    exact mem_powersetCard.mpr ⟨hpe, hB p hpB⟩
  refine (card_le_card hsub).trans ?_
  rw [card_powersetCard, Nat.choose_one_right, (mem_rim.mp he').1]

private theorem all_through (hA : Triangles A) (ht : Thin A) (hsize : #(rim A) ≤ 2)
    (he : e ∈ rim A) {x : V} (hx : x ∈ e) :
    above (rim A) {x} = rim A := by
  have hp : 0 < #(above (rim A) {x}) :=
    card_pos.mpr ⟨e, mem_above.mpr ⟨he, singleton_subset_iff.mpr hx⟩⟩
  have heven := Nat.even_iff.mp (even_rim_degree hA ht x)
  exact eq_of_subset_of_card_le (fun _ h ↦ (mem_above.mp h).1) (by omega)

/-- A nonempty exposed boundary in a thin family of triangles contains at least
three edges. -/
theorem three_le_card_rim (hA : Triangles A) (ht : Thin A) (he : ∃ e, Exposed A e) :
    3 ≤ #(rim A) := by
  by_contra! hl
  have hsize : #(rim A) ≤ 2 := by omega
  obtain ⟨e, he⟩ := he
  have he' := mem_rim.mpr he
  have hall {x : V} := all_through hA ht hsize he' (x := x)
  have hsingle : rim A = {e} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr he')
    intro f hf
    apply mem_singleton.mpr
    symm
    refine eq_of_subset_of_card_le ?_ (by rw [he.1, (mem_rim.mp hf).1])
    intro v hv
    have hfv : f ∈ above (rim A) {v} := (hall hv).symm ▸ hf
    exact singleton_subset_iff.mp (mem_above.mp hfv).2
  obtain ⟨x, hx⟩ := card_pos.mp (show 0 < #e by rw [he.1]; decide)
  have hn := Nat.even_iff.mp (even_rim_degree hA ht x)
  rw [hall hx, hsingle, card_singleton] at hn
  contradiction

end Surface

end TopologyByExample.PL
