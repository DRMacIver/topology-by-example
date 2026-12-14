/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Perfect

/-!
# Complements of countable sets in Baire spaces without isolated points

* `TopologyByExample.Set.Countable.dense_compl_of_baireSpace`: in a Baire `T₁` space without
  isolated points, the complement of a countable set is dense.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a Baire `T₁` space without isolated points, the complement of a countable set is
dense. -/
theorem Set.Countable.dense_compl_of_baireSpace [T1Space X] [BaireSpace X] [PerfectSpace X]
    {D : Set X} (hD : D.Countable) : Dense Dᶜ := by
  have h : Dᶜ = ⋂ d ∈ D, ({d}ᶜ : Set X) := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun hx d hd hxd ↦ hx (hxd ▸ hd), fun hx hxD ↦ hx x hxD rfl⟩
  rw [h]
  exact dense_biInter_of_isOpen (fun _ _ ↦ isOpen_compl_singleton) hD
    fun d _ ↦ dense_compl_singleton d

end TopologyByExample
