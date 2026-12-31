/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Location

/-!
# Recognising a marked cell from any corner

Reversing negative signs while moving to the lower corner gives
the marked face test. In particular every corner of a marked face
is occupied.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Layout

open Function

variable {α : Type*} {m : Mesh α} {s : Steps α} {r : Figures α}
  {i j k : Axis} {x y : α} {d e : Dir}

theorem lower (h : Layout m s r) {t : Bool} (hi : d i = some t) :
    r x d ↔ r (s.low i t x) (update d i (some true)) := by
  cases t
  · exact h.negative hi
  change r x d ↔ r x (update d i (some true))
  rw [← hi, update_eq_self]

theorem panel (h : Layout m s r) (x : α) (k : Axis) (b : Bits) :
    r x (quad k b) ↔ marks r (s.panel x k b).1 (s.panel x k b).2 := by
  have ht := cyclic k
  have hp : update (quad k b) (nextAxis k) (some true) (prevAxis k) =
      some (b (prevAxis k)) := by
    rw [update_of_ne ht.jk.symm, quad_other ht.ik.symm]
  have he : update (update (quad k b) (nextAxis k) (some true)) (prevAxis k) (some true) =
      plane k := by
    apply ht.ext
    · rw [update_of_ne ht.ik, update_of_ne ht.ij, quad_self, plane, quad_self]
    · rw [update_of_ne ht.jk, update_self, plane, quad_other ht.ij.symm]
      rfl
    rw [update_self, plane, quad_other ht.ik.symm]
    rfl
  rw [h.lower (quad_other ht.ij.symm _), h.lower hp, he]
  rfl

theorem vertex (h : Layout m s r) {a : Steps.Chosen (marks r)}
    (ha : s.onFace x a.val) : r x center := by
  obtain ⟨k, b, he⟩ := Steps.panel_of_on ha
  apply h.here ((h.panel x k b).mpr _)
  rw [← he]
  exact a.property

theorem endpoints (h : Layout m s r) (a : Steps.Seg s (marks r)) :
    r a.val.2 center ∧ r (s a.val.1 a.val.2) center := by
  obtain ⟨_, ha⟩ := Steps.edge_iff.mp a.property
  exact ⟨h.vertex ha.left, h.vertex (ha.right h.genuine)⟩

theorem node_iff (h : Layout m s r) : s.node (marks r) x ↔ r x center := by
  constructor
  · intro hx
    obtain ⟨f, hf⟩ := Steps.node_face h.genuine ⟨x, hx⟩
    exact h.vertex hf
  intro hx
  obtain ⟨_, ⟨k, b, rfl⟩, hb⟩ := h.some_quad hx
  let f : Steps.Chosen (marks r) := ⟨_, (h.panel _ _ _).mp hb⟩
  have he := s.panel_on x k b
  change s.onFace x f.val at he
  generalize hw : f.val = w at he
  have hv (e) (he : s.onEdge e w) : s.edges (marks r) e.1 e.2 :=
    Steps.edge_iff.mpr ⟨f, hw.symm ▸ he⟩
  rcases he with he | he | he | he <;> rw [he]
  · exact ⟨prevAxis w.1, .inl (hv _ (.inl rfl))⟩
  · exact ⟨prevAxis w.1, .inl (hv _ (.inr (.inl rfl)))⟩
  · exact ⟨nextAxis w.1, .inl (hv _ (.inr (.inr (.inr rfl))))⟩
  exact ⟨nextAxis w.1, .inr (by
    rw [Steps.back_forward]
    exact hv _ (.inr (.inr (.inr rfl))))⟩

end TopologyByExample.FixedPointIndex.Cubical.Layout
