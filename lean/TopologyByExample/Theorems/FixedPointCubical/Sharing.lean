/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Edges

/-!
# Transferring the fan conditions to face incidence

When the face colouring agrees across edges, connectivity of each
vertex fan also gives agreement at a common vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Layout

open Function

variable {α : Type*} {m : Mesh α} {s : Steps α} {r : Figures α}
  {i j k : Axis} {x y : α} {d e : Dir}

open Steps

theorem closed_of_wall (h : Layout m s r)
    (hc : ∀ x, r x center → ∃ (f : Mask) (p : Bits), f.Inc p ∧ r x = f.wall) :
    Closed r := by
  intro x i hi
  obtain ⟨f, p, hf, he⟩ := hc x (h.here hi)
  rw [he] at hi ⊢
  obtain ⟨d, e, hn, hh⟩ := hf.two ⟨_, _, rfl⟩ hi
  have hd := (hh d).mpr (.inl rfl)
  have he' := (hh e).mpr (.inr rfl)
  exact ⟨d, e, hn, hd.1, hd.2.1, hd.2.2.1, he'.1, he'.2.1, he'.2.2.1⟩

theorem lone (h : Layout m s r) {t : Bool}
    (hc : ∃! d, IsQuad d ∧ Part (ray i t) d ∧ r x d) : s.Lone (marks r) := by
  obtain ⟨d, ⟨hd, he, ht⟩, hu⟩ := hc
  obtain ⟨a, ha⟩ := h.name hd ht
  have hv := ha.edge h.fits (h.near ht) (ray_part.mp he)
  refine ⟨⟨_, Steps.edge_iff.mpr ⟨a, hv⟩⟩, a, fun b ↦ ⟨fun hb ↦ ?_, fun h' ↦ h' ▸ hv⟩⟩
  obtain ⟨e, he', hb'⟩ := of_line (a := b.val) hb h.fits (h.near ht)
  have heq := hu e ⟨hb'.isQuad, he', (hb'.mem h).mpr b.property⟩
  exact Subtype.ext (hb'.unique (heq.symm ▸ ha))

theorem lift_colours (s : Steps α) (x : α) (r : Figures α) (p : Chosen (marks r) → Bit) :
    ∃ c : Dir → Bit, ∀ d (a : Chosen (marks r)), s.represents x d a.val → c d = p a := by
  have aux (d : Dir) : ∃ t, ∀ a : Chosen (marks r), s.represents x d a.val → t = p a := by
    by_cases he : ∃ a : Chosen (marks r), s.represents x d a.val
    · obtain ⟨a, ha⟩ := he
      exact ⟨p a, fun _ hb ↦ congrArg p (Subtype.ext (ha.unique hb))⟩
    exact ⟨0, fun a ha ↦ (he ⟨a, ha⟩).elim⟩
  exact Classical.axiomOfChoice aux

theorem same_vertex (h : Layout m s r) {p : Chosen (marks r) → Bit}
    (hp : ∀ ⦃a b : Chosen (marks r)⦄ (e), s.onEdge e a.val → s.onEdge e b.val → p a = p b)
    {a b : Chosen (marks r)} (ha : s.onFace x a.val) (hb : s.onFace x b.val) :
    p a = p b := by
  obtain ⟨c, hc⟩ := lift_colours s x r p
  obtain ⟨f, g, z, hf, hg, ht, he⟩ := h.local_form x
  have hr := h.room (h.vertex ha)
  have hu : f.Uniform g c := by
    intro d e hd hd' hd'' he' i t hi hj
    obtain ⟨u, h₁⟩ := h.name (x := x) hd (he.symm ▸ hd')
    obtain ⟨v, h₂⟩ := h.name (x := x) hd'' (he.symm ▸ he')
    rw [hc _ _ h₁, hc _ _ h₂]
    exact hp _ (h₁.edge h.fits hr hi) (h₂.edge h.fits hr hj)
  obtain ⟨d, hd⟩ := ha.exists
  obtain ⟨e, he'⟩ := hb.exists
  rw [← hc d a hd, ← hc e b he']
  exact hu.joined hf hg ht hd.isQuad (he ▸ (hd.mem h).mpr a.property)
    he'.isQuad (he ▸ (he'.mem h).mpr b.property)

end TopologyByExample.FixedPointIndex.Cubical.Layout
