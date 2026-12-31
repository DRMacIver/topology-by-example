/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Parity
public import TopologyByExample.Theorems.PL.Surface.Closed

/-!
# Maintaining a connected spanning graph

A family of edges spans a connected graph if it crosses every nontrivial vertex cut.
Any one edge of an exposed boundary can be removed while preserving this condition.
A connected spanning graph needs at least one more edge for every new vertex when
extending a nonempty subgraph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

open Surface

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}
  {A B E T : Finset (Finset V)} {e : Finset V}

/-- The edges in a family cross every cut of the vertices. -/
def Spans (K : PreAbstractSimplicialComplex V) (E : Finset (Finset V)) : Prop :=
  ∀ A ⊆ cells K 1, A.Nonempty → A ≠ cells K 1 → ∃ e ∈ E, #(below A e) = 1

/-- Removing an edge of a boundary still leaves at least one edge across every cut. -/
theorem Spans.erase_of_rim [DecidableEq V] (h : Spans K E) (hT : Triangles T)
    (ht : Thin T) (hs : rim T ⊆ E) (he : e ∈ rim T) : Spans K (E.erase e) := by
  intro A hA ha hne
  obtain ⟨f, hf, hfA⟩ := h _ hA ha hne
  by_cases hfe : f = e
  · subst f
    let C := {g ∈ rim T | #(below A g) = 1}
    have hce : e ∈ C := mem_filter.mpr ⟨he, hfA⟩
    have hp := card_pos.mpr (show C.Nonempty from ⟨e, hce⟩)
    have hev : Even #C := even_rim_cut hT ht (fun _ hx ↦ (mem_cells.mp (hA hx)).2)
    rw [Nat.even_iff] at hev
    have hlt : #({e} : Finset (Finset V)) < #C := by rw [card_singleton]; omega
    obtain ⟨g, hg, hge⟩ := exists_mem_notMem_of_card_lt_card hlt
    obtain ⟨hgr, hgA⟩ := mem_filter.mp hg
    exact ⟨g, mem_erase.mpr ⟨fun h ↦ hge (mem_singleton.mpr h), hs hgr⟩, hgA⟩
  exact ⟨f, mem_erase.mpr ⟨hfe, hf⟩, hfA⟩

/-- A crossing edge has a unique endpoint outside the given side. -/
theorem crossing_vertex (hA : A ⊆ cells K 1) (he : e ∈ cells K 2)
    (hcross : #(below A e) = 1) :
    ∃ q ∈ cells K 1, q ⊆ e ∧ q ∉ A ∧
      ∀ p ∈ cells K 1, p ⊆ e → p ∉ A → p = q := by
  classical
  have hall : #(below (cells K 1) e) = 2 := by
    rw [below_eq_powersetCard (mem_cells.mp he).1 (by decide), card_powersetCard,
      Nat.choose_one_right, (mem_cells.mp he).2]
  have hsub : below A e ⊆ below (cells K 1) e := by
    intro p hp
    obtain ⟨hpA, hpe⟩ := mem_below.mp hp
    exact mem_below.mpr ⟨hA hpA, hpe⟩
  have hc : #(below (cells K 1) e \ below A e) = 1 := by
    rw [card_sdiff_of_subset hsub, hall, hcross]
  obtain ⟨q, hq⟩ := card_eq_one.mp hc
  have hqm := mem_sdiff.mp (show q ∈ below (cells K 1) e \ below A e by
    rw [hq]; exact mem_singleton_self _)
  obtain ⟨hqK, hqe⟩ := mem_below.mp hqm.1
  refine ⟨q, hqK, hqe, fun ha ↦ hqm.2 (mem_below.mpr ⟨ha, hqe⟩), ?_⟩
  intro p hp hpe hpA
  rw [← mem_singleton, ← hq]
  exact mem_sdiff.mpr ⟨mem_below.mpr ⟨hp, hpe⟩, fun h ↦ hpA (mem_below.mp h).1⟩

/-- Extending a nonempty subgraph to a connected spanning graph costs at least one
additional edge for each additional vertex. -/
theorem Spans.card_bound (h : Spans K E) (hE : E ⊆ cells K 2)
    (hA : A ⊆ cells K 1) (ha : A.Nonempty) (hB : B ⊆ E)
    (hBA : ∀ e ∈ B, ∀ p ∈ cells K 1, p ⊆ e → p ∈ A) :
    #B + #(cells K 1) ≤ #E + #A := by
  classical
  suffices ∀ n, #(cells K 1) ≤ #A + n → #B + #(cells K 1) ≤ #E + #A from
    this #(cells K 1) (Nat.le_add_left _ _)
  intro n hn
  induction n generalizing A B with
  | zero =>
    have := card_le_card hB
    omega
  | succ n ih =>
    by_cases hfull : A = cells K 1
    · rw [hfull]
      exact Nat.add_le_add_right (card_le_card hB) _
    obtain ⟨e, he, hcross⟩ := h _ hA ha hfull
    obtain ⟨q, hq, hqe, hqA, hu⟩ := crossing_vertex hA (hE he) hcross
    have heB : e ∉ B := fun hm ↦ hqA (hBA e hm q hq hqe)
    have h' : ∀ f ∈ insert e B, ∀ p ∈ cells K 1, p ⊆ f → p ∈ insert q A := by
      intro f hf p hp hpf
      rcases mem_insert.mp hf with rfl | hfB
      · by_cases hpA : p ∈ A
        · exact mem_insert_of_mem hpA
        · exact mem_insert.mpr (.inl (hu p hp hpf hpA))
      exact mem_insert_of_mem (hBA f hfB p hp hpf)
    have hn' : #(cells K 1) ≤ #(insert q A) + n := by
      rw [card_insert_of_notMem hqA]
      omega
    have hi := ih (insert_subset hq hA) (insert_nonempty _ _) (insert_subset he hB) h' hn'
    rw [card_insert_of_notMem heB, card_insert_of_notMem hqA] at hi
    omega


private theorem edge_crosses [DecidableEq V] {x y : V}
    (hA : A ⊆ cells K 1) (hx : {x} ∈ A) (hy : {y} ∉ A) :
    #(below A {x, y}) = 1 := by
  apply card_eq_one.mpr
  refine ⟨{x}, Subset.antisymm ?_ ?_⟩
  · intro p hp
    obtain ⟨hpA, hpe⟩ := mem_below.mp hp
    obtain ⟨z, rfl⟩ := card_eq_one.mp (mem_cells.mp (hA hpA)).2
    rw [singleton_subset_iff, mem_insert, mem_singleton] at hpe
    rcases hpe with rfl | rfl
    · exact mem_singleton_self _
    exact (hy hpA).elim
  · exact singleton_subset_iff.mpr (mem_below.mpr ⟨hx, singleton_subset_iff.mpr
      (mem_insert_self _ _)⟩)

/-- The full one-skeleton of a spherical surface connects its vertices. -/
theorem spans_cells (h : SphericalSurface K) : Spans K (cells K 2) := by
  classical
  intro A hA ha hne
  by_contra! hn
  have closed (t : Finset V) (ht : t ∈ K) (x : V) (hx : x ∈ t) (hxA : {x} ∈ A)
      (y : V) (hy : y ∈ t) : {y} ∈ A := by
    by_contra hyA
    have hxy : x ≠ y := by rintro rfl; exact hyA hxA
    have he : ({x, y} : Finset V) ∈ cells K 2 := by
      refine mem_cells.mpr ⟨(K.isRelLowerSet_faces ht).2 ?_ (insert_nonempty _ _), ?_⟩
      · exact insert_subset hx (singleton_subset_iff.mpr hy)
      · exact card_eq_two.mpr ⟨x, y, hxy, rfl⟩
    exact hn _ he (edge_crosses hA hxA hyA)
  let T := {t ∈ cells K 3 | ∃ x ∈ t, ({x} : Finset V) ∈ A}
  have ht : T.Nonempty := by
    obtain ⟨p, hp⟩ := ha
    obtain ⟨hpK, hp1⟩ := mem_cells.mp (hA hp)
    obtain ⟨x, rfl⟩ := card_eq_one.mp hp1
    obtain ⟨t, htK, ht3, hxt⟩ := h.pure _ hpK
    exact ⟨t, mem_filter.mpr ⟨mem_cells.mpr ⟨htK, ht3⟩, x, singleton_subset_iff.mp hxt, hp⟩⟩
  have hsat : Saturated T (cells K 3) := by
    intro t ht' s hs e he het hes
    obtain ⟨ht3, x, hx, hxA⟩ := mem_filter.mp ht'
    obtain ⟨y, hy⟩ := card_pos.mp (show 0 < #e by rw [he]; decide)
    exact mem_filter.mpr ⟨hs, y, hes hy, closed t (mem_cells.mp ht3).1 x hx hxA y (het hy)⟩
  have hfull := h.dualConnected T (filter_subset _ _) ht hsat
  apply hne
  refine Subset.antisymm hA ?_
  intro p hp
  obtain ⟨hpK, hp1⟩ := mem_cells.mp hp
  obtain ⟨y, rfl⟩ := card_eq_one.mp hp1
  obtain ⟨t, htK, ht3, hyt⟩ := h.pure _ hpK
  have hmem : t ∈ T := hfull.symm ▸ mem_cells.mpr ⟨htK, ht3⟩
  obtain ⟨x, hx, hxA⟩ := (mem_filter.mp hmem).2
  exact closed t htK x hx hxA y (singleton_subset_iff.mp hyt)

end TopologyByExample.PL.Matching
