/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotGraph
public import Mathlib.SetTheory.Cardinal.Finite
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Counting traces of complementary pieces

Partition the omitted set into countably many relatively closed pieces, each
connected by continua. The closed graph of a homeomorphism permutes the pieces.
In particular, the number of their closures containing a given point of the
subspace is a homeomorphism invariant.

## Reference

The permutation argument adapts Jan van Mill, *A countable dense homogeneous
space with a dense rigid open subspace*, Fundamenta Mathematicae 201 (2008),
91–98, Theorem 4.1, Claim 1. DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Unknot

variable {ι : Type*} {X : Set Cube} {P : ι → Set Cube}

/-- A countable partition of the complement into relatively closed pieces,
each connected by compact connected subsets. -/
structure TracePartition (X : Set Cube) (P : ι → Set Cube) : Prop where
  /-- The positive part of the cube lies in the subspace. -/
  pos : positive ⊆ X
  /-- No piece is empty. -/
  nonempty : ∀ i, (P i).Nonempty
  /-- Distinct pieces are disjoint. -/
  disjoint : Pairwise (Disjoint on P)
  /-- The pieces cover exactly the omitted points. -/
  cover : ⋃ i, P i = Xᶜ
  /-- Each piece is relatively closed among the omitted points. -/
  closed : ∀ i, closure (P i) ⊆ P i ∪ X
  /-- Any two points of a piece lie in a common continuum in the piece. -/
  joined : ∀ i, ∀ x ∈ P i, ∀ y ∈ P i, ∃ C ⊆ P i,
    IsCompact C ∧ IsPreconnected C ∧ x ∈ C ∧ y ∈ C

namespace TracePartition

theorem subset (hp : TracePartition X P) (i) : P i ⊆ Xᶜ :=
  hp.cover ▸ subset_iUnion P i

theorem eq_of_mem (hp : TracePartition X P) {x : Cube} {i j}
    (hi : x ∈ P i) (hj : x ∈ P j) : i = j :=
  by_contra fun h ↦ Set.disjoint_left.mp (hp.disjoint h) hi hj

variable [Countable ι]

/-- Sierpiński's theorem applied to the intersections with a continuum.
The pieces need only be closed relative to the omitted set. -/
theorem same_piece (hp : TracePartition X P) {C : Set Cube} (hc : IsCompact C)
    (hk : IsPreconnected C) (hs : C ⊆ Xᶜ) {x y : Cube} (hx : x ∈ C) (hy : y ∈ C)
    {i j} (hi : x ∈ P i) (hj : y ∈ P j) : i = j := by
  let A := fun i ↦ C ∩ P i
  have ha (i) : IsClosed (A i) := by
    have he : A i = C ∩ closure (P i) := by
      apply subset_antisymm (inter_subset_inter_right _ subset_closure)
      exact fun _ h ↦ ⟨h.1, (hp.closed i h.2).resolve_right (hs h.1)⟩
    rw [he]
    exact hc.isClosed.inter isClosed_closure
  have hd : Pairwise (Disjoint on A) := fun _ _ h ↦
    (hp.disjoint h).mono inter_subset_right inter_subset_right
  have hcov : C ⊆ ⋃ i, A i := by
    intro z hz
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hp.cover.symm ▸ hs hz : z ∈ ⋃ i, P i)
    exact mem_iUnion.mpr ⟨l, hz, hl⟩
  exact hk.subsingleton_setOf_inter_nonempty ha hd hc hcov ⟨x, hx, hx, hi⟩ ⟨y, hy, hy, hj⟩

private theorem moves (hp : TracePartition X P) (h : X ≃ₜ X) (i : ι) :
    ∃ j, sweep h (P i) ⊆ P j := by
  obtain ⟨x, hx⟩ := hp.nonempty i
  obtain ⟨y, hy⟩ := graph_total h hp.pos x
  have hy' := sweep_compl h (hp.subset i) (show y ∈ sweep h (P i) from ⟨x, hx, hy⟩)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hp.cover.symm ▸ hy' : y ∈ ⋃ i, P i)
  refine ⟨j, ?_⟩
  rintro z ⟨w, hw, hwz⟩
  obtain ⟨C, hs, hc, hk, hxC, hwC⟩ := hp.joined i x hx w hw
  have hs' := sweep_compl h (hs.trans (hp.subset i))
  have hz : z ∈ sweep h C := ⟨w, hwC, hwz⟩
  obtain ⟨l, hl⟩ := mem_iUnion.mp (hp.cover.symm ▸ hs' hz : z ∈ ⋃ i, P i)
  have he := hp.same_piece (closed_sweep h hc.isClosed).isCompact
    (sweep_preconnected h hp.pos hc.isClosed hk) hs' ⟨x, hxC, hy⟩ hz hj hl
  exact he.symm ▸ hl

omit [Countable ι] in
private theorem inverse_moves (hp : TracePartition X P) {h : X ≃ₜ X} {f g : ι → ι}
    (hf : ∀ i, sweep h (P i) ⊆ P (f i)) (hg : ∀ j, sweep h.symm (P j) ⊆ P (g j)) :
    LeftInverse g f := by
  intro i
  obtain ⟨x, hx⟩ := hp.nonempty i
  obtain ⟨y, hy⟩ := graph_total h hp.pos x
  exact hp.eq_of_mem (hg _ ⟨y, hf i ⟨x, hx, hy⟩, graph_swap _ hy⟩) hx

/-- Every homeomorphism induces a permutation of the complementary pieces
preserving all their incidences with points in the subspace. -/
theorem permutation (hp : TracePartition X P) (h : X ≃ₜ X) :
    ∃ e : ι ≃ ι, ∀ (x : X) i, x.val ∈ closure (P i) ↔ (h x).val ∈ closure (P (e i)) := by
  choose f hf using hp.moves h
  choose g hg using hp.moves h.symm
  have he := hp.inverse_moves hf hg
  refine ⟨⟨f, g, he, hp.inverse_moves (h := h.symm) hg hf⟩, fun x i ↦
    ⟨graph_adherence h hp.pos (hf i), fun hx ↦ ?_⟩⟩
  have h' := graph_adherence h.symm hp.pos (hg (f i)) (x := h x) hx
  rwa [he i, h.symm_apply_apply] at h'

/-- The number of complementary pieces accumulating at a point is invariant. -/
theorem card_traces (hp : TracePartition X P) (h : X ≃ₜ X) (x : X) :
    Nat.card {i | x.val ∈ closure (P i)} =
      Nat.card {i | (h x).val ∈ closure (P i)} := by
  obtain ⟨e, he⟩ := hp.permutation h
  exact Nat.card_congr (e.subtypeEquiv (he x))

end TracePartition

end TopologyByExample.Unknot
