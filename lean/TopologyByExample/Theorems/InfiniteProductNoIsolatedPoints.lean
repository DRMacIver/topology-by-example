/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Perfect

/-!
# Infinite products have no isolated points

* `TopologyByExample.perfectSpace_pi_of_infinite`: a product of infinitely many spaces with at
  least two points each has no isolated points.
* `TopologyByExample.CantorSet.instPerfectSpace`: in particular the Cantor set `ℕ → Bool` has no
  isolated points.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A product of infinitely many topological spaces, each with at least two points, has no
isolated points: a basic open set restricts only finitely many coordinates, and a point can be
changed at any other coordinate. -/
theorem perfectSpace_pi_of_infinite {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [Infinite ι] [∀ i, Nontrivial (A i)] : PerfectSpace (∀ i, A i) := by
  classical
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine mem_closure_iff.2 fun o ho hxo ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho x hxo
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset I
  obtain ⟨y, hy⟩ := exists_ne (x i)
  refine ⟨Function.update x i y, hsub fun a ha ↦ ?_, fun h ↦ hy ?_⟩
  · have hai : a ≠ i := fun h ↦ hi (h ▸ ha)
    rw [Function.update_of_ne hai]
    exact (hu a ha).2
  · have h' := congrFun (mem_singleton_iff.1 h) i
    simpa using h'

namespace CantorSet

/-- The Cantor set has no isolated points. -/
instance instPerfectSpace : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite

end CantorSet

end TopologyByExample
