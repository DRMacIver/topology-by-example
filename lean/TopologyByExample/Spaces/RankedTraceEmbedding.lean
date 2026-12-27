/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceTopology

/-!
# The original trace embeds as a closed subspace

Deletions from the same copy are precisely transported
closed subsets. All other copies have finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

/-- Place the original space in the refined line. -/
noncomputable def embed (r : X ≃ Branch) (g : Motion) : X → Space r :=
  out.symm ∘ place r g

theorem Deleted.pullback [T1Space X] {E : Set ℝ} (he : Deleted r E) (g : Motion) :
    IsClosed (place r g ⁻¹' E) := by
  induction he with
  | empty => exact isClosed_empty
  | image h F hf =>
    by_cases hgh : g = h
    · subst h
      rwa [preimage_image_eq _ (place_injective r g)]
    have hm (k : Motion) (x : X) : place r k x ∈ k.copy :=
      (place_range r k).le (mem_range_self x)
    have hi := (Motion.intersection hgh).preimage (place_injective r g).injOn
    apply (hi.subset ?_).isClosed
    rintro x ⟨y, _, he⟩
    exact ⟨hm g x, he ▸ hm h y⟩
  | union _ _ ha hb => exact ha.union hb

theorem embed_continuous (hr : Continuous r) (g : Motion) : Continuous (embed r g) := by
  have : T2Space X := T2Space.of_injective_continuous r.injective hr
  have hp : Continuous (place r g) := g.val.continuous.comp (code_continuous.comp hr)
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, h, E, he, h', hs⟩ := open_iff.mp hw _ hx
  exact ⟨place r g ⁻¹' U \ place r g ⁻¹' E, fun y hy ↦ hs (a := embed r g y) ⟨hy.1, hy.2⟩,
    (hu.preimage hp).sdiff (he.pullback g), h, h'⟩

theorem embed_closed (r : X ≃ Branch) (g : Motion) : IsClosedMap (embed r g) := by
  intro F hf
  have h : embed r g '' F = out ⁻¹' (place r g '' F) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y, hy, rfl⟩
    rintro ⟨y, hy, he⟩
    exact ⟨y, hy, out.injective he⟩
  rw [h]
  exact (Deleted.image g F hf).closed

theorem closed_embedding (hr : Continuous r) (g : Motion) : IsClosedEmbedding (embed r g) :=
  .of_continuous_injective_isClosedMap (embed_continuous hr g)
    (out.symm.injective.comp (place_injective r g)) (embed_closed r g)

end TopologyByExample.RankedTrace
