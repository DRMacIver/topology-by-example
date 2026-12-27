/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Cichon.Collapse.Poset
public import TopologyByExample.Forcing.Cichon.Submodel.Collapse

/-!
# Coherence of collapsed embeddings

A commuting triangle in the universe remains a commuting triangle in the
collapsed ground whenever the parameters are visible. Countable diagrams
can meet all the visibility requirements simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Filter

namespace TopologyByExample.Forcing.Reflection

variable {s : Hull.{u}} {P Q R : ForcingPoset (Set.univ : Set ZFSet.{u})}

theorem eventually_copy (P : ForcingPoset (Set.univ : Set ZFSet.{u})) :
    ∀ᶠ s in hulls, Nonempty (Copy s P) := by
  filter_upwards [eventually_mem P.P, eventually_mem P.le, eventually_mem P.one] with s hp hl ht
  obtain ⟨Q, hr⟩ := s.restrict P hp hl ht
  exact ⟨⟨hp, hl, ht, Q, hr⟩⟩

namespace Copy

variable (a : Copy s P) (b : Copy s Q) (c : Copy s R)

theorem ccc (h : HasCCC Set.univ P) : HasCCC s.model.carrier a.poset :=
  a.restrict.hasCCC a.carrier a.order h

theorem arrow_id (h : (CompleteEmbedding.id P).fn ∈ s.carrier) :
    a.arrow a (CompleteEmbedding.id P) h = CompleteEmbedding.id a.poset := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨x, hx, hxP, rfl⟩ := a.lift hp
  rw [arrow_apply _ _ _ _ hx hxP, CompleteEmbedding.id_apply hxP, CompleteEmbedding.id_apply hp]

theorem arrow_triangle {i : CompleteEmbedding P Q} {j : CompleteEmbedding Q R}
    {k : CompleteEmbedding P R} (hi : i.fn ∈ s.carrier) (hj : j.fn ∈ s.carrier)
    (hk : k.fn ∈ s.carrier) (h : j.comp i = k) :
    (b.arrow c j hj).comp (a.arrow b i hi) = a.arrow c k hk := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨x, hx, hxP, rfl⟩ := a.lift hp
  rw [CompleteEmbedding.comp_apply _ _ hp, arrow_apply _ _ _ _ hx hxP,
    arrow_apply _ _ _ _ (Arrow.visible_apply hi i.isFunc hx hxP) (i.apply_mem_P hxP),
    arrow_apply _ _ _ _ hx hxP, ← h, CompleteEmbedding.comp_apply _ _ hxP]

theorem preimage_triangle {i : CompleteEmbedding P Q} {j : CompleteEmbedding Q R}
    {k : CompleteEmbedding P R} (hi : i.fn ∈ s.carrier) (hj : j.fn ∈ s.carrier)
    (hk : k.fn ∈ s.carrier) (h : j.comp i = k) (G : Set ZFSet.{u}) :
    (a.arrow b i hi).preimage ((b.arrow c j hj).preimage G) = (a.arrow c k hk).preimage G := by
  rw [← CompleteEmbedding.preimage_comp, a.arrow_triangle b c hi hj hk h]

end Copy

end TopologyByExample.Forcing.Reflection
