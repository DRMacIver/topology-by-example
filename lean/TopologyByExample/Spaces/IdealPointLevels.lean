/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPanel

/-!
# Comparing the two rank tests on initial segments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

/-- A cell carries the first finitely many marks. -/
def cells : Set Label := {d | ∃ i, supp d = initial i}

/-- Each fibre of the child-set map is used only finitely often by
either admission rule. -/
theorem fibre_finite {V : Label → Prop} (hV : Rules V) {a} (ha : V a) (T : Set Label) :
    {d ∈ supp a | supp d = T}.Finite := by
  obtain ⟨H, hh, hg, hc⟩ := hV.pieces ha
  have h (P : Piece) (hp : P ∈ H) :
      {d ∈ P.carrier | d ∈ supp a ∧ supp d = T}.Finite := by
    by_cases he : ∃ d ∈ P.carrier, d ∈ supp a ∧ supp d = T
    · obtain ⟨d, hd, hm, ht⟩ := he
      obtain ⟨K, hk, hs⟩ := (hg P hp).2 _ ((hg P hp).1 _ hd) (hV.child ha _ hm)
      refine hk.subset ?_
      rintro e ⟨hep, _, he'⟩
      exact hs _ hep fun i _ ↦ by simp [RankedSupports.code, ht, he']
    exact finite_empty.subset fun d hd ↦ (he ⟨d, hd⟩).elim
  refine (hh.biUnion h).subset fun d hd ↦ ?_
  obtain ⟨P, hp, he⟩ := hc d hd.1
  exact mem_iUnion₂.mpr ⟨P, hp, he, hd⟩

/-- A support consisting of cells is sparse at every label admitted by
either rule, since such a label omits a mark. -/
theorem cells_sparse {V W : Label → Prop} (hV : Rules V) (hW : Rich W)
    {a b} (ha : V a) (hb : W b) (hs : supp a ⊆ cells) : SparseAt (supp a) b := by
  have h : ∃ j, mark j ∉ supp b := by
    by_contra! he
    have hf := Copies.finite hW ⟨code b, b, hb, rfl⟩
    apply infinite_univ (α := strip)
    refine hf.subset ?_
    rintro ⟨_, i, rfl⟩ _
    exact (code_true _ _).mpr (he i)
  obtain ⟨j, hj⟩ := h
  apply sparse_test hj
  refine ((finite_Iic j).biUnion fun i _ ↦ fibre_finite hV ha (initial i)).subset ?_
  rintro d ⟨hd, hn⟩
  obtain ⟨i, hi⟩ := hs hd
  refine mem_iUnion₂.mpr ⟨i, mem_Iic.mpr ?_, hd, hi⟩
  apply le_of_not_gt
  exact fun h ↦ hn (hi.symm ▸ mem_image_of_mem mark (mem_Iio.mpr h))

/-- For cells, admission amounts to the rank condition on the marks. -/
theorem cell_change {W : Label → Prop} (hW : Rich W) {d : Label} (hd : d ∈ cells)
    (hr : ∀ e ∈ supp d, rank e < rank d) : W d := by
  obtain ⟨i, hi⟩ := hd
  refine hW.finite (hi.symm ▸ initial_finite i) fun e he ↦ ⟨hr e he, ?_⟩
  rw [hi] at he
  obtain ⟨j, _, rfl⟩ := he
  exact mark_valid hW j

end Ranked.Tree

end TopologyByExample.IdealPoint
