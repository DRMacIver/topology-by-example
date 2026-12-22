/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessGraphLaws

/-!
# Perfect normality of graphs over spaces with a `Gδ` diagonal

A graph on a dense set may have uncountably many edges, and then its set of vertices need not be a
`Gδ` set. It is one if the diagonal of the space `X` of vertices is a `Gδ` set, because each edge
with both ends in a small open set lies in the neighbourhoods of the vertices in that set. So the
graph over a perfectly normal space with a `Gδ` diagonal is perfectly normal.

## Main statements

* `TopologyByExample.EdgeGraph.perfectlyNormalSpace_of_isGδ_diagonal`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

universe u

namespace EdgeGraph

variable {X : Type u} [TopologicalSpace X] {S : Set X} {E G : Type*} [TopologicalSpace E]
  [TopologicalSpace G] (O : EdgeGraph S E G)

include O

/-- If the diagonal of the space of vertices is a `Gδ` set, then the points of the edges are
covered by countably many closed sets that contain no vertices. -/
theorem exists_isClosed_iUnion_edges (hd : IsGδ (diagonal X)) :
    ∃ F : ℕ → Set G, (∀ n, IsClosed (F n)) ∧ (∀ n x, O.v x ∉ F n) ∧
      ∀ i t, ∃ n, O.e i t ∈ F n := by
  obtain ⟨D, hD, hDd⟩ := isGδ_iff_eq_iInter_nat.1 hd
  have hxD (n : ℕ) (x : X) : (x, x) ∈ D n := mem_iInter.1 (hDd ▸ mem_diagonal x) n
  choose U V hU hV hxU hxV hUV using fun n x ↦ isOpen_prod_iff.1 (hD n) x x (hxD n x)
  let W (n m : ℕ) : Set G := ⋃ x, O.tube (U n x ∩ V n x) (m + 1)
  have hW (n m) : IsOpen (W n m) :=
    isOpen_iUnion fun x ↦ O.isOpen_tube ((hU n x).inter (hV n x)) (by positivity)
  refine ⟨fun k ↦ (W k.unpair.1 k.unpair.2)ᶜ, fun k ↦ (hW _ _).isClosed_compl, fun k x h ↦
    h (mem_iUnion.2 ⟨x, O.v_mem_tube.2 ⟨hxU _ _, hxV _ _⟩⟩), fun i t ↦ ?_⟩
  have hne : (i.a.val, i.b.val) ∉ diagonal X := fun h ↦ i.ne (Subtype.ext h)
  rw [hDd, mem_iInter, not_forall] at hne
  obtain ⟨n, hn⟩ := hne
  refine ⟨Nat.pair n ⌈|O.h t|⌉₊, fun h ↦ ?_⟩
  rw [Nat.unpair_pair] at h
  obtain ⟨x, hx⟩ := mem_iUnion.1 h
  have hm := Nat.le_ceil |O.h t|
  rcases O.e_mem_tube.1 hx with h | h | h
  · exact hn (hUV n x ⟨h.1.1, h.2.2⟩)
  · linarith [h.2, neg_abs_le (O.h t)]
  · linarith [h.2, le_abs_self (O.h t)]

/-- The graph over a perfectly normal space with a `Gδ` diagonal is perfectly normal. -/
theorem perfectlyNormalSpace_of_isGδ_diagonal [CompletelyNormalSpace E] [PerfectlyNormalSpace E]
    [PerfectlyNormalSpace X] (hd : IsGδ (diagonal X)) : PerfectlyNormalSpace G where
  toNormalSpace := O.normalSpace
  closed_gdelta C hC := by
    obtain ⟨F, hF, hvF, heF⟩ := O.exists_isClosed_iUnion_edges hd
    obtain ⟨U, hU, hCU⟩ := isGδ_iff_eq_iInter_nat.1
      (PerfectlyNormalSpace.closed_gdelta (hC.preimage O.isClosedEmbedding_v.continuous))
    have hE (i : DenseGraphEdge S) := isGδ_iff_eq_iInter_nat.1
      (PerfectlyNormalSpace.closed_gdelta (hC.preimage (O.isOpenEmbedding_e i).continuous))
    choose P hP hCP using hE
    -- The points of `F n` outside the `m`-th neighbourhood of `C` in their edge.
    let Q (n m : ℕ) : Set G := (F n)ᶜ ∪ ⋃ i, O.e i '' P i m
    have hQ (n m) : IsOpen (Q n m) := (hF n).isOpen_compl.union
      (isOpen_iUnion fun i ↦ (O.isOpenEmbedding_e i).isOpenMap _ (hP i m))
    have h : C = (⋂ n, (O.v '' (U n)ᶜ)ᶜ) ∩ ⋂ n, ⋂ m, Q n m := by
      ext z
      simp only [mem_inter_iff, mem_iInter]
      rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
      · have hx : O.v x ∈ C ↔ ∀ n, x ∈ U n := by rw [← mem_preimage, hCU, mem_iInter]
        have hQx (n m) : O.v x ∈ Q n m := Or.inl (hvF n x)
        simp only [mem_compl_iff, O.isClosedEmbedding_v.injective.mem_set_image, not_not, hx, hQx,
          implies_true, and_true]
      · have ht : O.e i t ∈ C ↔ ∀ m, t ∈ P i m := by rw [← mem_preimage, hCP, mem_iInter]
        rw [ht]
        constructor
        · exact fun h ↦ ⟨fun n ⟨x, _, hx⟩ ↦ O.e_ne_v hx.symm,
            fun n m ↦ Or.inr (mem_iUnion.2 ⟨i, mem_image_of_mem _ (h m)⟩)⟩
        · rintro ⟨-, h⟩ m
          obtain ⟨n, hn⟩ := heF i t
          obtain ⟨j, hj⟩ := mem_iUnion.1 ((h n m).resolve_left (not_not_intro hn))
          obtain ⟨rfl, htP⟩ := O.e_mem_image.1 hj
          exact htP
    rw [h]
    exact (IsGδ.iInter_of_isOpen fun n ↦
      (O.isClosedEmbedding_v.isClosedMap _ (hU n).isClosed_compl).isOpen_compl).inter
      (IsGδ.iInter fun n ↦ IsGδ.iInter_of_isOpen (hQ n))

end EdgeGraph

end TopologyByExample
