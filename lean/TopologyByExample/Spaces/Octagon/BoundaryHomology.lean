/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Boundary
public import TopologyByExample.Spaces.Octagon.LoopClass

/-!
# Crossing classes under the boundary map

An annular crossing becomes a loop on the spine. Its radial approaches
cancel in homology, leaving precisely the chosen multiple of its core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Spine

open Bridge Thirds Surface

variable (p : Fin 3 → ℕ) (q : Fin 3 → ℤ)

/-- A radial crossing of the surface viewed in the spine. -/
def crossing (i : Fin 3) : Path (graph p (left ())) (graph p (left ())) :=
  (crossPath i).map (boundary p q).continuous

theorem crossing_apply (i : Fin 3) (t : I) :
    crossing p q i t = boundary p q (line attach attach t ⟨i, 0⟩) := rfl

theorem crossing_class (i : Fin 3) :
    loopClass (crossing p q i) = q i • e p i := by
  have he : loopClass (turnPath (q i)) = q i • epsilon := by
    rw [loopClass, ← turnPath_zero, turn_difference]
  rw [e, ← map_zsmul, ← he, loopClass_map]
  apply loopClass_radial _ _ ⟨fun t ↦ spoke p i (t, 0), by fun_prop⟩
  · intro t
    rw [crossing_apply, boundary_lower]
    rfl
  · intro t
    rw [crossing_apply, boundary_upper]
    rfl
  intro t
  rw [crossing_apply, boundary_central, wind_zero, zero_add]
  rfl

theorem boundary_beta (i : Fin 3) :
    hmap (boundary p q) 1 (beta i) = q i • e p i - q 2 • e p 2 := by
  rw [beta, difference_map]
  change difference (crossing p q i) (crossing p q 2) = _
  rw [difference_sub _ (.refl _), ← loopClass, ← loopClass, crossing_class, crossing_class]

end TopologyByExample.CWOctagon.Spine
