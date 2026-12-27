/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrientationWeight
public import TopologyByExample.Cardinals.StarExpansion
public import TopologyByExample.Cardinals.StarInequalities
import Mathlib.Tactic.TypeStar

/-!
# Weak extent of the orientation space

For each plain vertex prescribe one outgoing arrow. Each other
vertex can carry only finitely many such arrows. This gives a
point-finite open expansion of a closed discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.OrientationSpace

universe u

open Cardinals

variable {α : Type u}

local notation "V" => OrientationSpace α

private def target (a : α) : V := step (plain a) (plain a) (plain a)

private def patch (a : α) : Set V := cylinder {(plain a, target a)}

private theorem patch_plain (a b : α) : plain a ∈ patch b ↔ a = b := by
  constructor
  · intro h
    rcases h _ (Finset.mem_singleton_self _) with h | h
    · exact (plain.inj h.1).symm
    simp [extra, raw, Consistent] at h
  rintro rfl p hp
  rw [Finset.mem_singleton.mp hp]
  exact Or.inl ⟨rfl, by simp [target]⟩

private theorem finite_patches (v : V) : {a : α | v ∈ patch a}.Finite := by
  have hi : Function.Injective (plain (α := α)) := fun _ _ ↦ plain.inj
  have hf := ((extra v).finite_toSet.image Prod.fst).insert v
  refine (hf.preimage hi.injOn).subset fun a ha ↦ ?_
  rcases ha _ (Finset.mem_singleton_self _) with h | h
  · exact Or.inl h.1
  exact Or.inr ⟨_, h, rfl⟩

/-- A point-finite expansion of the plain vertices gives the lower bound. -/
theorem weakExtent_eq [Infinite α] : weakExtent V = #α := by
  refine le_antisymm ((weakExtent_le_density _).trans ((density_le_weight _).trans weight_le))
    (mk_le_weakExtent_of_markers plain plain_closed_discrete.1 patch
      (fun _ ↦ isOpen_cylinder _) patch_plain ?_)
  exact fun v ↦ (le_aleph0_iff_set_countable.mpr (finite_patches v).countable).trans
    (aleph0_le_weakExtent _)

end TopologyByExample.OrientationSpace
