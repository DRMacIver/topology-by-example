/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Spaces.FaceDiscCochains

/-!
# Finite cardinal invariants of the attached disc

The 42 edges form an antichain. To partition the face order into 42 chains,
match each vertex with an incident edge and each triangle with one of its
edges. Each matching is injective, so the faces assigned to an edge form a chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.FaceDisc

open Cardinals.Unfloored

private abbrev Index := Fin 84

private def vertices (v : V) : Index := ⟨42 + v.val, by omega⟩
private def edges (e : E) : Index := ⟨e.val, by omega⟩
private def trianglesIdx (t : T) : Index := ⟨57 + t.val, by omega⟩

private def faceAt (i : Index) : Finset V :=
  if h : i.val < 42 then
    let e := edge ⟨i.val, h⟩
    {e.1, e.2}
  else if h' : i.val < 57 then {⟨i.val - 42, by omega⟩}
  else triangle ⟨i.val - 57, by omega⟩

private theorem validFace : ∀ i, Face (faceAt i) := by decide +kernel

private def point (i : Index) : Space := ⟨faceAt i, validFace i⟩

set_option maxHeartbeats 1600000 in
-- The kernel compares the 84 faces and checks all subsets of each of the 27 triangles.
private theorem bijective : Function.Bijective point := by
  have hinj : ∀ i j, faceAt i = faceAt j → i = j := by decide +kernel
  have hall : ∀ t : T, (triangle t).powerset ⊆
      insert ∅ (Finset.univ.image faceAt) := by
    decide +kernel
  refine ⟨fun i j h ↦ hinj i j (congrArg Space.val h), fun s ↦ ?_⟩
  obtain ⟨hne, t, ht⟩ := s.property
  have hm := hall t (Finset.mem_powerset.mpr ht)
  obtain ⟨i, -, hi⟩ := Finset.mem_image.mp ((Finset.mem_insert.mp hm).resolve_left hne.ne_empty)
  exact ⟨i, Space.ext hi⟩

private noncomputable def table : Table Index Space where
  point := Equiv.ofBijective point bijective
  rel i j := decide (faceAt j ⊆ faceAt i)
  spec i j := by
    rw [Topology.IsUpperSet.specializes_iff_le, decide_eq_true_eq]
    rfl

-- Match the boundary vertices along the two circuits, the ring vertices
-- along the ring and the centre to a spoke. For the three blocks of triangles
-- use respectively the two blocks of outer spokes and the central spokes.
private def chain (i : Index) : E :=
  if h : i.val < 42 then ⟨i.val, h⟩
  else if h : i.val < 45 then ⟨i.val - 42, by omega⟩
  else if h : i.val < 47 then ⟨i.val - 41, by omega⟩
  else if h : i.val < 57 then ⟨i.val - 23, by omega⟩
  else if h : i.val < 75 then ⟨i.val - 51, by omega⟩
  else ⟨i.val - 42, by omega⟩

private instance : T0Space Space :=
  (t0Space_iff_inseparable Space).2 fun _ _ h ↦ le_antisymm
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

set_option maxHeartbeats 1600000 in
-- The chain check compares every pair of face indices in the specialization table.
/-- The maximal faces are the triangles, the minimal faces the vertices.
The edge antichain and the chain partition give the same bound on spread. -/
public theorem finiteProfile : Profile Space 84 84 27 15 42 15 :=
  table.profile_t0 trianglesIdx vertices edges chain (by decide +kernel)

/-- The face space has 15 vertices, 42 edges and 27 triangles. -/
public theorem size : Cardinal.mk Space = 84 := by
  simpa using finiteProfile.size

end TopologyByExample.FaceDisc
