/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Connected components under homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism takes each connected component onto the component of the image point. -/
theorem Homeomorph.image_connectedComponent_eq (h : X ≃ₜ Y) (x : X) :
    h '' connectedComponent x = connectedComponent (h x) := by
  simpa only [connectedComponentIn_univ, image_univ, EquivLike.range_eq_univ] using
    h.image_connectedComponentIn (mem_univ x)
