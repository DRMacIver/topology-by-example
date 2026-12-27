/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrientationDegrees
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Superconnectedness of the orientation space

For finitely many nonempty basic open sets, choose a name avoiding
all targets. The plain vertex with that name lies in all the closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrientationSpace

variable {α : Type*} [Infinite α]

local notation "V" => OrientationSpace α

/-- The closures of any finitely many nonempty open sets meet. -/
theorem superconnected : SuperconnectedSpace V := by
  constructor
  intro S hf _ ho
  have := hf.to_subtype
  choose point hp using fun i : S ↦ (ho _ i.property).2
  choose s hs ht using fun i : S ↦ exists_cylinder (ho _ i.property).1 (hp i)
  let T (i : S) := Prod.snd '' (s i : Set (V × V))
  have hT : (⋃ i, T i).Finite := finite_iUnion fun i ↦ (s i).finite_toSet.image _
  have hi : Function.Injective (plain (α := α)) := fun _ _ ↦ plain.inj
  obtain ⟨a, ha⟩ := (hT.preimage hi.injOn).exists_notMem
  refine ⟨plain a, fun U hu ↦ ?_⟩
  let i : S := ⟨U, hu⟩
  exact closure_mono (ht i) (plain_mem_closure (consistent_of_mem (hs i))
    fun h ↦ ha (mem_iUnion.mpr ⟨i, h⟩))

end TopologyByExample.OrientationSpace
