/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactVertices

/-!
# Recovering the labelled arrows of a compact rigid network

The complement of the vertices has exactly the open edges as its
components. A homeomorphism matches their closures. Rigidity identifies
the square coordinates and therefore the direction and label of each edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Plan (inside)

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)
  [TotallySeparatedSpace E] [TotallySeparatedSpace B]

private theorem maps_strip (h : D.Point ≃ₜ D.Point) (e f : E)
    (hm : (h '' D.strip e ∩ D.strip f).Nonempty) :
    h '' D.strip e ⊆ D.strip f := by
  have hc := (D.connected_strip e).isPreconnected.image h h.continuous.continuousOn
  have hs : h '' D.strip e ⊆ D.zone univ := image_subset_iff.mpr
    ((D.strip_zone e).trans (D.image_zone h))
  intro x hx
  obtain ⟨g, hg⟩ := D.cover (hs hx)
  exact D.constant_edge hc hs ⟨x, hx, hg⟩ hm ▸ hg

theorem image_strip (h : D.Point ≃ₜ D.Point) (e : E) :
    ∃ f, h '' D.strip e = D.strip f := by
  obtain ⟨x, hx⟩ := (D.connected_strip e).nonempty
  obtain ⟨f, hf⟩ := D.cover (D.image_zone h (D.strip_zone e hx))
  refine ⟨f, Subset.antisymm (D.maps_strip h e f ⟨_, ⟨_, hx, rfl⟩, hf⟩) ?_⟩
  intro y hy
  have hm := D.maps_strip h.symm f e ⟨x, ⟨_, hf, h.symm_apply_apply x⟩, hx⟩
  exact ⟨_, hm ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩

variable [CompactSpace E] [T2Space E] [T2Space B]

theorem preserves (h : D.Point ≃ₜ D.Point) (e : E) :
    ∃ f, D.mark f = D.mark e ∧ (∀ i, h (D.vertex i (D.endpoint i e)) =
      D.vertex i (D.endpoint i f)) ∧ ∀ x, h (D.put e x) = D.put f x := by
  obtain ⟨f, he⟩ := D.image_strip h e
  have hr : h '' range (D.put e) = range (D.put f) := by
    rw [← D.closure_strip, h.image_closure, he, D.closure_strip]
  let a := (D.embeds e).toIsEmbedding.toHomeomorph
  let b := (D.embeds f).toIsEmbedding.toHomeomorph
  let c := (h.image (range (D.put e))).trans (Homeomorph.setCongr hr)
  have hid := RigidSquare.rigidSpace.out (a.trans (c.trans b.symm))
  have fix (x) : h (D.put e x) = D.put f x := by
    have hx : b.symm (c (a x)) = x := DFunLike.congr_fun hid x
    exact congrArg Subtype.val (b.symm_apply_eq.mp hx)
  have ht : D.mark e = D.mark f := by
    by_contra ht
    have hs : D.put f (D.pin false e) ∈ D.strip f := by
      rw [D.strip_inside]
      exact mem_image_of_mem _ (show D.pin false e ∈ inside (D.mark f) from
        ⟨puncture_injective.ne ht, puncture_injective.ne (D.nz e)⟩)
    rw [← he, ← fix, h.injective.mem_set_image, D.put_pin] at hs
    exact hs
  refine ⟨f, ht.symm, fun i ↦ ?_, fix⟩
  have hp : D.pin i e = D.pin i f := by simp [pin, ht]
  rw [← D.put_pin, fix, hp, D.put_pin]

theorem maps_nodes (h : D.Point ≃ₜ D.Point) (i : Bool) : MapsTo h
    (range (D.vertex i)) (range (D.vertex i)) := by
  rintro _ ⟨b, rfl⟩
  obtain ⟨e, he⟩ := show ∃ e, D.endpoint i e = b from by
    by_contra! hn
    exact D.many i b (countable_empty.mono fun e he ↦ (hn e he).elim)
  obtain ⟨f, -, hf, -⟩ := D.preserves h e
  rw [← he, hf]
  exact mem_range_self _

omit [TotallySeparatedSpace E] [TotallySeparatedSpace B] in
theorem embeds_vertex (i : Bool) : IsClosedEmbedding (D.vertex i) := by
  have hsurj : Surjective (D.endpoint i) := by
    intro b
    by_contra! hn
    exact D.many i b (countable_empty.mono fun e he ↦ (hn e he).elim)
  have hq := (D.endpoint_cont i).isClosedMap.isQuotientMap (D.endpoint_cont i) hsurj
  have hc : Continuous (D.vertex i) := by
    rw [hq.continuous_iff]
    exact (D.quotient.continuous.comp (continuous_id.prodMk (D.continuous_pin i))).congr
      fun e ↦ D.put_pin i e
  have := hsurj.compactSpace (D.endpoint_cont i)
  exact hc.isClosedEmbedding (D.vertex_injective i)

end Diagram

end TopologyByExample.Cayley.Compact
