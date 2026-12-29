/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Names

/-!
# Edge incidence seen from an endpoint

Along a fixed ray the incident quadrants correspond to the incident
faces. The two signs of the remaining coordinate describe both
positions of an incident face with a given normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open Function

variable {i j k : Axis} {x y : α} {d e : Dir} {t u : Bool} {b c : Bits}

variable {a f : Entry α} {m : Mesh α}

theorem low_sides : s.onEdge a f ↔
    ∃ j k u, Tri a.1 j k ∧ f = (k, s.low j u a.2) := by
  have h := cyclic a.1
  constructor
  · intro he
    rcases onEdge_iff.mp he with ht | ht | ht | ht
    · exact ⟨_, _, true, h.flip, ht⟩
    · exact ⟨_, _, false, h.flip, ht⟩
    · exact ⟨_, _, true, h, ht⟩
    exact ⟨_, _, false, h, ht⟩
  rintro ⟨j, k, u, ht, rfl⟩
  have hv : (j = nextAxis a.1 ∧ k = prevAxis a.1) ∨
      (j = prevAxis a.1 ∧ k = nextAxis a.1) := by
    have := h.covers j
    have := h.covers k
    have := ht.ij
    have := ht.ik
    have := ht.jk
    grind
  apply onEdge_iff.mpr
  rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · cases u
    · exact .inr (.inr (.inr rfl))
    exact .inr (.inr (.inl rfl))
  cases u
  · exact .inr (.inl rfl)
  exact .inl rfl

theorem represents.edge (h : s.represents x d a) (hf : m.Fits s) (hx : m.Room x)
    (he : d i = some t) : s.onEdge (s.line x i t) a := by
  obtain ⟨k, b, rfl, rfl⟩ := h
  obtain ⟨hi, hb⟩ := quad_ray (ray_part.mpr he)
  obtain ⟨j, hji, hjk, -⟩ := Mesh.square_axes _ _ hi
  have ht : Tri i j k := ⟨hji.symm, hi, hjk⟩
  refine low_sides.mpr ⟨_, _, b j, ht, ?_⟩
  rw [panel_eq hf hx ht, hb]
  rfl

theorem of_line (h : s.onEdge (s.line x i t) a) (hf : m.Fits s) (hx : m.Room x) :
    ∃ d, Part (ray i t) d ∧ s.represents x d a := by
  obtain ⟨j, k, u, ht, he⟩ := low_sides.mp h
  change Tri i j k at ht
  let b : Bits := update (fun _ ↦ u) i t
  refine ⟨quad k b, ?_, k, b, rfl, ?_⟩
  · rw [ray_part, quad_other ht.ik, show b i = t from update_self ..]
  rw [he, panel_eq hf hx ht, show b i = t from update_self ..,
    show b j = u from update_of_ne ht.ij.symm ..]
  rfl

theorem onEdge.quadrant (h : s.onEdge (i, x) a) (hf : m.Fits s) (hx : m.Room x) :
    ∃ d, Part (ray i true) d ∧ s.represents x d a := of_line (t := true) h hf hx

end TopologyByExample.FixedPointIndex.Cubical.Steps
