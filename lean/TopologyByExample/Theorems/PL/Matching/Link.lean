/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Base
public import TopologyByExample.Theorems.PL.Realization.Faces

/-!
# Counting faces in links of finite complexes

In a link the faces are obtained by deleting the common vertices from a family of cofaces.
The deletion bijection keeps track of incidence with any additional disjoint set of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

variable {V : Type*} [DecidableEq V] {p t : Finset V}

/-- Removing a common subset is injective on a family of cofaces. -/
theorem card_image_sdiff {A B : Finset (Finset V)} (h : A ⊆ above B p) :
    #(A.image (· \ p)) = #A := by
  apply card_image_iff.mpr
  intro s hs t ht hst
  exact (union_sdiff_of_subset (mem_above.mp (h hs)).2).symm.trans
    ((congrArg (p ∪ ·) hst).trans (union_sdiff_of_subset (mem_above.mp (h ht)).2))

variable [Finite V] {K : PreAbstractSimplicialComplex V} {k : ℕ}

/-- A link face gives a coface of the prescribed size. -/
theorem union_mem_above (h : t ∈ cells (link K p) k) :
    p ∪ t ∈ above (cells K (#p + k)) p := by
  obtain ⟨⟨_, htp, htK⟩, htk⟩ := mem_cells.mp h
  exact mem_above.mpr ⟨mem_cells.mpr ⟨htK, by rw [card_union_of_disjoint htp.symm, htk]⟩,
    subset_union_left⟩

/-- Removing the common vertices gives a face of the link. -/
theorem sdiff_mem_cells (h : t ∈ above (cells K (#p + k)) p) (hk : 0 < k) :
    t \ p ∈ cells (link K p) k := by
  obtain ⟨ht, hpt⟩ := mem_above.mp h
  obtain ⟨htK, htk⟩ := mem_cells.mp ht
  have hc : #(t \ p) = k := by rw [card_sdiff_of_subset hpt, htk, Nat.add_sub_cancel_left]
  exact mem_cells.mpr ⟨⟨card_pos.mp (hc.symm ▸ hk), disjoint_sdiff_self_left,
    by rw [union_sdiff_of_subset hpt]; exact htK⟩, hc⟩

/-- Removing the common vertices sends any family of cofaces into the link. -/
theorem image_sdiff_subset_cells {A : Finset (Finset V)}
    (h : A ⊆ above (cells K (#p + k)) p) (hk : 0 < k) :
    A.image (· \ p) ⊆ cells (link K p) k := by
  intro s hs
  obtain ⟨s', hs', rfl⟩ := mem_image.mp hs
  exact sdiff_mem_cells (h hs') hk

/-- Counting the cofaces of a disjoint set in the link is equivalent to counting
cofaces of its union with the original face in the complex. -/
theorem card_above_link (K : PreAbstractSimplicialComplex V) (h : Disjoint t p)
    (hk : 0 < k) :
    #(above (cells (link K p) k) t) = #(above (cells K (#p + k)) (p ∪ t)) := by
  refine card_bij' (fun a _ ↦ p ∪ a) (fun b _ ↦ b \ p) ?_ ?_ ?_ ?_
  · intro a ha
    obtain ⟨haK, hta⟩ := mem_above.mp ha
    exact mem_above.mpr ⟨(mem_above.mp (union_mem_above haK)).1, union_subset_union_right hta⟩
  · intro b hb
    obtain ⟨hbK, hptb⟩ := mem_above.mp hb
    obtain ⟨hpb, htb⟩ := union_subset_iff.mp hptb
    exact mem_above.mpr ⟨sdiff_mem_cells (mem_above.mpr ⟨hbK, hpb⟩) hk,
      subset_sdiff.mpr ⟨htb, h⟩⟩
  · intro a ha
    exact union_sdiff_cancel_left (mem_cells.mp (mem_above.mp ha).1).1.2.1.symm
  · intro b hb
    exact union_sdiff_of_subset (union_subset_iff.mp (mem_above.mp hb).2).1

/-- A level of a link corresponds to proper cofaces of a given rank. -/
theorem card_cells_link (K : PreAbstractSimplicialComplex V) (p : Finset V) (hk : 0 < k) :
    #(cells (link K p) k) = #(above (cells K (#p + k)) p) := by
  have ha (A : Finset (Finset V)) : above A ∅ = A := by
    ext s
    rw [mem_above, and_iff_left (empty_subset s)]
  simpa only [ha, union_empty] using card_above_link K (disjoint_empty_left p) hk

end TopologyByExample.PL.Matching
