/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Labels
public import TopologyByExample.Theorems.ColourGraph.Rectangles

/-!
# Assigning disjoint clopen horizontal pieces to exceptional points

A graph has at most one point over each base point. Thus a choice
of a covering rectangle at each exceptional point is a single-valued
labelling on a nowhere dense set in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable [T1Space D] [PSpace D]

/-- Cover the points over a nowhere dense set by rectangles whose
horizontal factors have been shrunk to disjoint clopen sets. -/
theorem assign (h : ClopenOnNowhereDense D) {E : Set D} (he : IsNowhereDense E)
    {ι : Type*} [Countable ι] (H : ι → Set D) (K : ι → Set Y) (ho : ∀ i, IsOpen (H i))
    (hc : ∀ x ∈ A, ∃ i, x ∈ g.rect (H i) (K i)) :
    ∃ C : ι → Set D, (∀ i, IsClopen (C i)) ∧ (∀ i, C i ⊆ H i) ∧
      (Pairwise fun i j ↦ Disjoint (C i) (C j)) ∧
      ∀ x ∈ A, g.base x ∈ E → ∃ i, x ∈ g.rect (C i) (K i) := by
  let F := {x ∈ A | g.base x ∈ E}
  choose k hk using fun x : F ↦ hc x x.property.1
  let L (i : ι) := {d | ∃ x : F, k x = i ∧ g.base x = d}
  have hn : IsNowhereDense (⋃ i, L i) := by
    refine IsNowhereDense.mono ?_ he
    intro d hd
    obtain ⟨_,⟨x,_,rfl⟩⟩ := mem_iUnion.mp hd
    exact x.property.2
  have hd : Pairwise fun i j ↦ Disjoint (L i) (L j) := by
    intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨x,rfl,rfl⟩ ⟨y,rfl,hy⟩
    exact hij (congrArg k (Subtype.ext (g.injective hy.symm)))
  have hs (i : ι) : L i ⊆ H i := by
    rintro _ ⟨x,rfl,rfl⟩
    exact (hk x).1
  obtain ⟨C,hC,hL,hH,hD,-⟩ := h.labels L H hn hd ho hs
  refine ⟨C,hC,hH,hD,fun x hx hx' ↦ ?_⟩
  let z : F := ⟨x,hx,hx'⟩
  exact ⟨k z,hL _ ⟨z,rfl,rfl⟩,(hk z).2⟩

namespace Side

variable {g} (s : g.Side A B) (t : g.Side B A)

/-- Disjoint clopen horizontal pieces on one side covering all required
points above a given exceptional set. -/
structure Pieces (E : Set D) where
  /-- Horizontal pieces. -/
  C : ℕ → Set D
  /-- Each horizontal piece is clopen. -/
  clopen : ∀ n, IsClopen (C n)
  /-- The horizontal pieces stay inside the prescribed bounds. -/
  subset : ∀ n, C n ⊆ s.H n
  /-- No two different pieces intersect. -/
  disjoint : Pairwise fun i j ↦ Disjoint (C i) (C j)
  /-- All required exceptional points on this side are covered. -/
  cover : ∀ x ∈ A, g.base x ∈ E → ∃ n, x ∈ g.rect (C n) (s.K n)

/-- Use a single countable family of labels for both sides. -/
theorem pieces (h : ClopenOnNowhereDense D) {E : Set D} (he : IsNowhereDense E) :
    ∃ u : s.Pieces E, ∃ v : t.Pieces E, ∀ n m, Disjoint (u.C n) (v.C m) := by
  let H := Sum.elim s.H t.H
  let K := Sum.elim s.K t.K
  have ho (i : ℕ ⊕ ℕ) : IsOpen (H i) := by
    cases i with
    | inl n => exact s.horizontal n
    | inr n => exact t.horizontal n
  have hc (x : X) (hx : x ∈ A ∪ B) : ∃ i, x ∈ g.rect (H i) (K i) := by
    rcases hx with ha | hb
    · obtain ⟨n,hn⟩ := s.cover x ha
      exact ⟨.inl n,hn⟩
    obtain ⟨n,hn⟩ := t.cover x hb
    exact ⟨.inr n,hn⟩
  obtain ⟨C,hC,hs,hd,hx⟩ := g.assign h he H K ho hc
  refine ⟨⟨C ∘ Sum.inl,fun n ↦ hC _,fun n ↦ hs _,
    fun _ _ h ↦ hd (Sum.inl_injective.ne h),?_⟩,
    ⟨C ∘ Sum.inr,fun n ↦ hC _,fun n ↦ hs _,
    fun _ _ h ↦ hd (Sum.inr_injective.ne h),?_⟩,fun _ _ ↦ hd (by simp)⟩
  · intro x ha hE
    obtain ⟨n | m,hi⟩ := hx x (Or.inl ha) hE
    · exact ⟨n,hi⟩
    exact (t.avoid x ha m (hs _ hi.1) (subset_closure hi.2)).elim
  intro x hb hE
  obtain ⟨n | m,hi⟩ := hx x (Or.inr hb) hE
  · exact (s.avoid x hb n (hs _ hi.1) (subset_closure hi.2)).elim
  exact ⟨m,hi⟩

end Side

end GraphMap

end TopologyByExample.ColourGraph
