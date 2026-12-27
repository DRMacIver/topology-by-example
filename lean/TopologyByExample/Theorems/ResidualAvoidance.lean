/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Order.Filter.CountableInter

/-!
# Avoiding countably many points

A countable set has residual complement in a T₁ space
without isolated points, in particular in a nondegenerate
connected T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- No singleton can be open in a nontrivial connected T₁ space. -/
theorem not_isOpen_singleton_of_preconnected [PreconnectedSpace X] [Nontrivial X]
    (x : X) : ¬ IsOpen ({x} : Set X) := by
  intro ho
  have he := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty x)
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set X) by rw [he]; trivial)

/-- A residual set avoids all points in a prescribed countable
set if the ambient space has no isolated points. -/
theorem compl_mem_residual_of_no_isolated_points (h : ∀ x : X, ¬ IsOpen ({x} : Set X))
    {S : Set X} (hs : S.Countable) : Sᶜ ∈ residual X := by
  have : Countable S := hs.to_subtype
  have ha : (⋂ x : S, {x.val}ᶜ) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦ residual_of_dense_open isOpen_compl_singleton
      (dense_compl_singleton_iff_not_open.mpr (h x.val))
  exact mem_of_superset ha fun x hx hh ↦ mem_iInter.mp hx ⟨x, hh⟩ rfl

/-- In a nontrivial preconnected T₁ space the complement of any
countable set is residual. -/
theorem compl_mem_residual_of_preconnected [PreconnectedSpace X] [Nontrivial X]
    {S : Set X} (hs : S.Countable) : Sᶜ ∈ residual X :=
  compl_mem_residual_of_no_isolated_points not_isOpen_singleton_of_preconnected hs

end TopologyByExample
