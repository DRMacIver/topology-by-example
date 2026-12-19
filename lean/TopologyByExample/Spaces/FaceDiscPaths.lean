/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDisc
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Paths in the face space of the attached disc

Every vertex joins to the centre along at most two edges. The upper-set topology
gives a least path connected open neighbourhood at each face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FaceDisc

private theorem step {a b : Space} (h : a ≤ b) : Joined b a :=
  ((Topology.IsUpperSet.specializes_iff_le.mpr h).joinedIn
    (Set.mem_univ _) (Set.mem_univ _)).joined

private theorem edge {a b : V} (h : Face {a, b}) : Joined (vertex a) (vertex b) := by
  let s : Space := ⟨{a, b}, h⟩
  exact (step (show vertex a ≤ s by simp [s])).symm.trans
    (step (show vertex b ≤ s by simp [s]))

private def near (a : V) : Fin 9 :=
  if a = 3 then 7 else if a = 4 then 8 else if a = 2 then 2
  else ⟨(a.val - 5) % 9, Nat.mod_lt _ (by decide)⟩

private theorem centre (s : Space) : Joined s (vertex 14) := by
  obtain ⟨a, ha⟩ := s.property.1
  have h : ∀ a, Face {a, w (near a)} := by decide
  have h' : ∀ i, Face {w i, 14} := by decide
  exact (step (vertex_le.mpr ha)).trans ((edge (h a)).trans (edge (h' _)))

instance : PathConnectedSpace Space :=
  ⟨inferInstance, fun a b ↦ (centre a).trans (centre b).symm⟩

/-- Every face has a least open neighbourhood with a minimum. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Space := inferInstance

end TopologyByExample.FaceDisc
