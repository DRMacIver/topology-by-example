/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Walls
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The boundary of a cubical solid with split nerve

A field of two-valued edge labels on the boundary admits a potential
whenever its sum around each boundary face vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

variable {i : Axis} {x : α} {k : α → Prop}

theorem edge_out (h : m.Fits s) (hk : m.Thick k) (he : s.edges (s.front k) i x) :
    ¬core s k i x := by
  rintro ⟨hx, ha, hb, hc⟩
  rcases he with e | e | e | e
  · exact e.2 ⟨hx, ha⟩
  · exact e.2 ⟨hb, hc⟩
  · exact e.2 ⟨hx, hb⟩
  · exact e.2 ⟨ha, by rw [h.rev.commute (hk hx).rev]; exact hc⟩

/-- Cubical boundary duality expressed with edge potentials. -/
theorem simple_front [Finite α] (h : m.Fits s) (hk : m.Thick k) (hr : m.Rooted k)
    (hd : (m.cubes k).Splits) : s.Simple (s.front k) :=
  s.boundary_complete k (fun _ hx ↦ h.commute (hk hx)) (primal h hk hd)
    (dual h hk hr hd) (fun _ _ he ↦ ⟨edge_side h hk he, edge_out h hk he⟩)

assert_standard_axioms simple_front

end TopologyByExample.FixedPointIndex.Cubical.Mesh
