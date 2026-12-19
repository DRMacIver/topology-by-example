/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyNetwork

/-!
# Relabelling vertices and edges

A bijection respecting source, target and label acts by permuting the
two families of uniform coordinates. The square coordinate is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Plan

open Equiv

variable {V E : Type} (P : Plan V E)

/-- Symmetry of an oriented labelled network. -/
structure Symmetry where
  /-- Permutation of the vertices. -/
  nodes : Perm V
  /-- Permutation of the oriented edges. -/
  edges : Perm E
  src : ∀ e, nodes (P.src e) = P.src (edges e)
  dst : ∀ e, nodes (P.dst e) = P.dst (edges e)
  mark : ∀ e, P.mark (edges e) = P.mark e

namespace Symmetry

variable {P} (a : P.Symmetry)

/-- Reverse the permutations of vertices and edges. -/
def reverse : P.Symmetry where
  nodes := a.nodes.symm
  edges := a.edges.symm
  src e := by rw [Equiv.symm_apply_eq, a.src, Equiv.apply_symm_apply]
  dst e := by rw [Equiv.symm_apply_eq, a.dst, Equiv.apply_symm_apply]
  mark e := (a.mark (a.edges.symm e)).symm.trans (by rw [Equiv.apply_symm_apply])

/-- Pull back uniform coordinates along the inverse permutation. -/
def switch {A : Type} (p : Perm A) (f : A →ᵤ I) : A →ᵤ I :=
  UniformFun.ofFun fun i ↦ UniformFun.toFun f (p.symm i)

theorem continuous_switch {A : Type} (p : Perm A) : Continuous (switch p) :=
  (show LipschitzWith 1 (switch p) from
    UniformFun.lipschitzWith_iff.mpr fun _ ↦ UniformFun.lipschitzWith_eval _).continuous

/-- Permute the first two factors of the ambient product. -/
def shift (z : Model V E) : Model V E :=
  (switch a.nodes z.1, switch a.edges z.2.1, z.2.2)

theorem shift_point (v : V) : a.shift (point v) = point (a.nodes v) := by
  simp only [shift, switch, point, spike, UniformFun.toFun_ofFun, Equiv.symm_apply_eq,
    Prod.mk.injEq, EmbeddingLike.apply_eq_iff_eq, funext_iff, and_true]
  intro i
  split_ifs <;> simp_all [Equiv.symm_apply_eq]

theorem shift_edge (e : E) (x : RigidSquare) :
    a.shift (P.edge e x) = P.edge (a.edges e) x := by
  simp only [shift, switch, edge, vector, spike, UniformFun.toFun_ofFun, Equiv.symm_apply_eq,
    a.src, a.dst, a.mark, Prod.mk.injEq, EmbeddingLike.apply_eq_iff_eq, funext_iff, and_true]
  constructor <;>
    intro i <;> split_ifs <;> simp_all [Equiv.symm_apply_eq, a.src, a.dst]

/-- Restrict the ambient permutation to the network. -/
def map (z : P.Space) : P.Space := by
  refine ⟨a.shift z.val, ?_⟩
  rcases z with ⟨_, ⟨v, rfl⟩ | ⟨e, x, rfl⟩⟩
  · exact Or.inl ⟨_, (a.shift_point _).symm⟩
  exact Or.inr ⟨_, x, (a.shift_edge _ _).symm⟩

theorem inverse : LeftInverse a.reverse.map a.map := by
  intro z
  apply P.val_injective
  rcases z with ⟨_, ⟨v, rfl⟩ | ⟨e, x, rfl⟩⟩
  · change a.reverse.shift (a.shift (point v)) = _
    rw [a.shift_point, a.reverse.shift_point]
    exact congrArg point (a.nodes.symm_apply_apply v)
  change a.reverse.shift (a.shift (P.edge e x)) = _
  rw [a.shift_edge, a.reverse.shift_edge]
  exact congrArg (fun f ↦ P.edge f x) (a.edges.symm_apply_apply e)

theorem continuous_map : Continuous a.map := by
  by_cases hw : P.weak = true
  · refine continuous_def.mpr fun U hU ↦ (P.weak_open hw _).mpr fun e ↦ ?_
    have he : a.map ∘ P.put e = P.put (a.edges e) :=
      funext fun x ↦ P.val_injective (a.shift_edge e x)
    rw [← preimage_comp, he]
    exact hU.preimage (P.continuous_put _)
  rw [(P.induced (Bool.eq_false_iff.mpr hw)).continuous_iff]
  exact (((continuous_switch a.nodes).comp continuous_fst).prodMk
    (((continuous_switch a.edges).comp continuous_snd.fst).prodMk
      continuous_snd.snd)).comp P.continuous_val

/-- The action on the entire network induced by a symmetry. -/
def act : P.Space ≃ₜ P.Space where
  toFun := a.map
  invFun := a.reverse.map
  left_inv := a.inverse
  right_inv := a.reverse.inverse
  continuous_toFun := a.continuous_map
  continuous_invFun := a.reverse.continuous_map

theorem act_vertex (v : V) : a.act (P.vertex v) = P.vertex (a.nodes v) :=
  P.val_injective (a.shift_point _)

theorem act_put (e : E) (x : RigidSquare) : a.act (P.put e x) = P.put (a.edges e) x :=
  P.val_injective (a.shift_edge _ _)

end Symmetry

end Plan

end TopologyByExample.Cayley
