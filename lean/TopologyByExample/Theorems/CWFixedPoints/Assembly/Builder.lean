/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Line

/-!
# Building a CW complex from a graph and higher cells

Check the frontier and disjointness conditions on the ambient images
of vertices, edges and high cells. This constructs the CW structure
on the subspace that they cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Skeleton

open Piece

variable {X ι : Type} [TopologicalSpace X] [T2Space X] (G : Skeleton X)

theorem cw_add [Finite ι] (D : ι → HighCell X) {A : Set X} (hn : A.Nonempty)
    (hu : ∀ x, x ∈ A ↔ x ∈ G.space ∨ ∃ i, x ∈ (D i).whole)
    (hg : ∀ i, Disjoint (D i).cell G.space)
    (hd : Pairwise fun i j ↦ Disjoint (D i).cell (D j).cell)
    (hl : ∀ i x, x ∈ range (D i).wall →
      x ∈ G.space ∨ ∃ j, (D j).dim < (D i).dim ∧ x ∈ (D j).whole) :
    CWComplexSpace A := by
  have := G.finite.to_subtype
  let F : G.points ⊕ G.E ⊕ ι → Piece X :=
    Sum.elim (vertex ∘ Subtype.val) (Sum.elim (line G) (high ∘ D))
  have hvertex (x : X) : x ∈ (vertex x).whole := by rw [vertex_whole]; rfl
  have hp (v : G.points) : (vertex v.val).cell ⊆ G.space := by
    rw [vertex_cell, singleton_subset_iff]
    exact G.point v.property
  have he (e : G.E) : (line G e).cell ⊆ G.space := by
    rw [line_cell]
    rintro _ ⟨t, ht, rfl⟩
    exact G.on_edge _ (Ioo_subset_Icc_self ht)
  have ha (v : G.points) (e : G.E) : Disjoint (vertex v.val).cell (line G e).cell := by
    rw [vertex_cell, line_cell, disjoint_singleton_left]
    rintro ⟨t, ht, h⟩
    exact G.away e t ht (h.symm ▸ v.property)
  refine Piece.cw F hn ?_ ?_ ?_
  · rintro (v | e | i) (w | f | j) h
    · change Disjoint (vertex v.val).cell (vertex w.val).cell
      rw [vertex_cell, vertex_cell]
      exact disjoint_singleton.mpr (Subtype.val_injective.ne (fun hv ↦ h (hv ▸ rfl)))
    · exact ha v f
    · exact (hg j).symm.mono_left (hp v)
    · exact (ha w e).symm
    · change Disjoint (line G e).cell (line G f).cell
      rw [line_cell, line_cell]
      exact G.separate (fun he ↦ h (he ▸ rfl))
    · exact (hg j).symm.mono_left (he e)
    · exact (hg i).mono_right (hp w)
    · exact (hg i).mono_right (he f)
    exact hd (fun hi ↦ h (hi ▸ rfl))
  · rintro (v | e | i) x hx
    · change x ∈ (vertex v.val).rim at hx
      rw [vertex_rim] at hx
      exact hx.elim
    · exact ⟨.inl ⟨x, line_rim G e hx⟩, zero_lt_one, hvertex x⟩
    have hw : x ∈ range (D i).wall := by rw [(D i).range_wall]; exact hx
    rcases hl i x hw with h | ⟨j, hj, h⟩
    · rcases G.cases h with h | ⟨e, he⟩
      · have hdim : 0 < (D i).dim := lt_trans zero_lt_one (D i).high
        exact ⟨.inl ⟨x, h⟩, hdim, hvertex x⟩
      exact ⟨.inr (.inl e), (D i).high,
        (show x ∈ (line G e).whole by rw [line_whole]; exact image_mono Ioo_subset_Icc_self he)⟩
    exact ⟨.inr (.inr j), hj, h⟩
  intro x
  rw [hu]
  constructor
  · rintro (h | ⟨i, hi⟩)
    · rcases G.cases h with h | ⟨e, h⟩
      · exact ⟨.inl ⟨x, h⟩, hvertex x⟩
      exact ⟨.inr (.inl e),
        (show x ∈ (line G e).whole by rw [line_whole]; exact image_mono Ioo_subset_Icc_self h)⟩
    exact ⟨.inr (.inr i), hi⟩
  rintro ⟨(v | e | i), h⟩
  · change x ∈ (vertex v.val).whole at h
    rw [vertex_whole, mem_singleton_iff] at h
    exact Or.inl (h.symm ▸ G.point v.property)
  · change x ∈ (line G e).whole at h
    rw [line_whole] at h
    exact Or.inl (Or.inr (mem_iUnion.mpr ⟨e, h⟩))
  exact Or.inr ⟨i, h⟩

theorem cw (h : G.space.Nonempty) : CWComplexSpace G.space := by
  refine G.cw_add (ι := Empty) Empty.elim h (fun _ ↦ ?_) (fun i ↦ i.elim)
    (fun i ↦ i.elim) (fun i ↦ i.elim)
  simp

end TopologyByExample.FixedPointIndex.Skeleton
