/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Dual

/-!
# Edges incident on a wall

The sides of a marked face are among the edges of either incident
cube. An edge touching a boundary face is never an interior edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

variable {α : Type*} {s : Steps α}

/-- Edges lying on at least one of the specified faces. -/
def Steps.edges (s : Steps α) (q : Marks α) : Marks α := fun i x ↦
  q (nextAxis i) x ∨ q (nextAxis i) (s⁻¹ (prevAxis i) x) ∨
  q (prevAxis i) x ∨ q (prevAxis i) (s⁻¹ (nextAxis i) x)

/-- On the surface of marked faces, closed edge labels have potentials. -/
def Steps.Simple (s : Steps α) (q : Marks α) : Prop :=
  s.Complete (s.edges q) q

namespace Mesh

variable {m : Mesh α} {x y : α} {i j : Axis} {k : α → Prop}

theorem corner.positive (hc : m.corner x y) (h : m.Fits s) (hx : m.Room x)
    (he : m.pos y i = m.pos x i) :
    m.link i y (s i y) ∧ m.corner x (s i y) := by
  have hp (j : Axis) :
      m.pos x j ≤ (m.pos y + basis i) j ∧ (m.pos y + basis i) j ≤ m.pos x j + 1 := by
    rw [Pi.add_apply]
    by_cases hji : j = i
    · subst j
      rw [basis_self, he]
      omega
    rw [basis_other hji, add_zero]
    exact hc.coord j
  obtain ⟨z, hz, he'⟩ := hx (m.pos y + basis i) (fun j ↦ by have := hp j; omega)
  have hl : m.link i y z := ⟨m.local_edge hc.1 hz (he'.symm ▸ step_near _ _), he'⟩
  rw [h hl]
  exact ⟨hl, hz, by rw [he']; exact fun j ↦ (hp j).1⟩

theorem face_corner (h : m.Fits s) (hk : m.Thick k) (hf : s.faces k i x) :
    ∃ z, k z ∧ m.corner z x ∧ ∀ j, j ≠ i → m.pos x j = m.pos z j := by
  rcases hf with hx | hx
  · exact ⟨x, hx, m.corner_self _, fun _ _ ↦ rfl⟩
  have hl := h.forward (hk hx) i
  rw [Steps.forward_back] at hl
  exact ⟨_, hx, hl.corner, fun j hj ↦ by
    have he := congrFun hl.2 j
    rwa [Pi.add_apply, basis_other hj, add_zero] at he⟩

theorem sides_left (h : m.Fits s) (hk : m.Thick k) (hf : s.faces k i x)
    (hji : j ≠ i) : m.sides k j x := by
  obtain ⟨z, hz, hc, hev⟩ := face_corner h hk hf
  obtain ⟨hl, hu⟩ := hc.positive h (hk hz) (hev _ hji)
  exact ⟨_, z, hl, hz, hc, hu⟩

theorem sides_right (h : m.Fits s) (hk : m.Thick k) {l : Axis}
    (hf : s.faces k i (s⁻¹ l x)) (hji : j ≠ i) (hli : l ≠ i) (hjl : j ≠ l) :
    m.sides k j x := by
  obtain ⟨z, hz, hc, hev⟩ := face_corner h hk hf
  obtain ⟨hl, hu⟩ := hc.positive h (hk hz) (hev _ hli)
  rw [Steps.forward_back] at hl hu
  have hj : m.pos x j = m.pos z j := by
    have he := congrFun hl.2 j
    rwa [Pi.add_apply, basis_other hjl, add_zero, hev _ hji] at he
  obtain ⟨hl', hu'⟩ := hu.positive h (hk hz) hj
  exact ⟨_, z, hl', hz, hu, hu'⟩

theorem edge_side (h : m.Fits s) (hk : m.Thick k) (he : s.edges (s.front k) i x) :
    m.sides k i x := by
  have a : i ≠ nextAxis i := (show ∀ i, i ≠ nextAxis i by decide) i
  have b : i ≠ prevAxis i := (show ∀ i, i ≠ prevAxis i by decide) i
  have c : prevAxis i ≠ nextAxis i := (show ∀ i, prevAxis i ≠ nextAxis i by decide) i
  rcases he with e | e | e | e
  · exact sides_left h hk e.1 a
  · exact sides_right h hk e.1 a c b
  · exact sides_left h hk e.1 b
  · exact sides_right h hk e.1 b (Ne.symm c) a

end Mesh

end TopologyByExample.FixedPointIndex.Cubical
