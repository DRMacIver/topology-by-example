/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Function
import Mathlib.Data.Nat.Set

/-!
# Forward orbits of a self-map

The orbit of a point lies in every forward invariant set containing it.
Separating its first term leaves the orbit of its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X : Type*}

/-- The full orbit consists of the starting point and the orbit of its image. -/
theorem range_iterate_eq_insert (f : X → X) (x : X) :
    (range fun n : ℕ ↦ f^[n] x) = insert x (range fun n : ℕ ↦ f^[n] (f x)) := by
  rw [insert_eq]
  exact (Nat.range_of_succ (fun n : ℕ ↦ f^[n] x)).symm

/-- An invariant set containing a point contains its entire forward orbit. -/
theorem range_iterate_subset_of_mapsTo {f : X → X} {x : X} {s : Set X}
    (hf : MapsTo f s s) (hx : x ∈ s) : (range fun n : ℕ ↦ f^[n] x) ⊆ s :=
  range_subset_iff.mpr fun n ↦ hf.iterate n hx

end TopologyByExample
