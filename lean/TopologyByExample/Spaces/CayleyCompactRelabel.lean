/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactQuotient

/-!
# Relabelling a compact bipartite network

Continuous permutations of the arrows and vertices respecting incidence
and labels act on the compact quotient by leaving the rigid square
coordinates unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)

/-- A continuous automorphism of the labelled diagram. -/
structure Symmetry where
  /-- Homeomorphisms of the two vertex spaces. -/
  nodes : B ≃ₜ B
  /-- Homeomorphism of the edge space. -/
  edges : E ≃ₜ E
  inc : ∀ i e, D.endpoint i (edges e) = nodes (D.endpoint i e)
  label : ∀ e, D.mark (edges e) = D.mark e

namespace Symmetry

variable {D} (a : D.Symmetry)

/-- The inverse permutation of vertices and edges. -/
def reverse : D.Symmetry where
  nodes := a.nodes.symm
  edges := a.edges.symm
  inc i e := by rw [Homeomorph.eq_symm_apply, ← a.inc, Homeomorph.apply_symm_apply]
  label e := by rw [← a.label (a.edges.symm e), Homeomorph.apply_symm_apply]

/-- Extend the incidence permutations to all points. -/
def move : D.Point → D.Point
  | .node i b => .node i (a.nodes b)
  | .edge e x hx => .edge (a.edges e) x (by rwa [a.label])

theorem move_put (e : E) (x : RigidSquare) :
    a.move (D.put e x) = D.put (a.edges e) x := by
  rcases D.put_cases e x with ⟨i, rfl⟩ | hx
  · have hp : D.pin i (a.edges e) = D.pin i e := by simp [pin, a.label]
    rw [D.put_pin, ← hp, D.put_pin, a.inc]
    rfl
  rw [D.put_edge _ _ hx, D.put_edge _ _ (show x ∈ Plan.inside (D.mark (a.edges e))
    from by rwa [a.label])]
  rfl

theorem continuous_move : Continuous a.move := by
  rw [D.quotient.continuous_iff]
  exact (D.quotient.continuous.comp
    ((a.edges.continuous.comp continuous_fst).prodMk continuous_snd)).congr
    fun z ↦ (a.move_put z.1 z.2).symm

theorem inverse : LeftInverse a.reverse.move a.move := by
  intro z
  obtain ⟨⟨e, x⟩, rfl⟩ := D.surj z
  rw [pack, a.move_put, a.reverse.move_put]
  exact congrArg (fun f ↦ D.put f x) (a.edges.symm_apply_apply e)

/-- The induced homeomorphism of the compact network. -/
def act : D.Point ≃ₜ D.Point where
  toFun := a.move
  invFun := a.reverse.move
  left_inv := a.inverse
  right_inv := a.reverse.inverse
  continuous_toFun := a.continuous_move
  continuous_invFun := a.reverse.continuous_move

theorem act_put (e : E) (x : RigidSquare) :
    a.act (D.put e x) = D.put (a.edges e) x := a.move_put e x

theorem act_vertex (i : Bool) (b : B) :
    a.act (D.vertex i b) = D.vertex i (a.nodes b) := rfl

end Symmetry

end Diagram

end TopologyByExample.Cayley.Compact
