/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Height
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.FreeNorm

/-!
# Rotation orbits on the surface complex

A standard rotation fixes a vertex and acts freely on the edge set.
The norm on edges is therefore onto the fixed chains. A fixed
homology class also has a fixed cycle representative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

open Subgroup

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t) (i : Fin 3)

theorem vertex_fixed :
    ∃ v, L.a₀ (t.rot i) v = v ∧ L.sum v = 1 := by
  let s := vertex (1 : t.D).val i
  refine ⟨descend L.K (atom s), ?_, by rw [sum_proj, aug_atom]⟩
  rw [a₀, orbitRep_descend, push_atom]
  have e : t.rot i • s = s := by
    change tr₀ _ (vertex _ _) = _
    rw [tr₀_vertex, ← Subgroup.coe_mul]
    exact (congrArg (fun d : t.D ↦ vertex d.val i) (mul_one _)).trans
      ((congrArg (fun d : t.D ↦ vertex d.val i) (one_mul _).symm).trans (vertex_rot 1 i))
  rw [e]

theorem free_rotation :
    letI := orbitAction L.K (Edge t)
    IsCancelSMul (zpowers (t.rot i)) (Orbits L.K (Edge t)) := by
  let _ := orbitAction L.K (Edge t)
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x h
  obtain ⟨x, rfl⟩ := orbitOf_surjective L.K x
  obtain ⟨k, hk⟩ := (orbitOf_eq L.K (g.val • x) x).mp h
  have he : k.val = g.val := mul_right_cancel
    (show k.val * x.pos = g.val * x.pos from congrArg Edge.pos hk)
  have hc : AtCorner g.val := by
    obtain ⟨n, hn⟩ := mem_zpowers_iff.mp g.property
    exact ⟨i, n, by rw [← hn, Subgroup.coe_zpow]⟩
  exact Subtype.ext (L.corner _ (he ▸ k.property) hc)

theorem edge_norm (x) (hx : L.a₁ (t.rot i) x = x) :
    ∃ y, norm L.a₁ (t.rot i) (t.n i) y = x := by
  let _ := orbitAction L.K (Edge t)
  have := L.free_rotation i
  have hf : IsOfFinOrder (t.rot i) :=
    isOfFinOrder_iff_pow_eq_one.mpr ⟨t.n i, lt_of_lt_of_le (by decide) (t.two i), t.rot_pow i⟩
  rw [← L.order]
  exact norm_surjective hf x hx

theorem invariant_lift (v) (h : L.action (t.rot i) v = v) :
    ∃ z, L.π z = v ∧ L.zAct (t.rot i) z = z := by
  obtain ⟨z, rfl⟩ := L.onto v
  obtain ⟨c, hc, he⟩ := L.norm_zero_filling (t.rot_pow i) z h
  let _ := orbitAction L.K t.W
  obtain ⟨b, hb⟩ := norm_kernel (lt_of_lt_of_le (by decide) (t.two i)) (t.rot_pow i) c he
  change L.a₂ (t.rot i) b - b = c at hb
  rw [← hb, map_sub, bound_equivariant] at hc
  refine ⟨z - L.bound b, by rw [map_sub, π_bound, sub_zero], ?_⟩
  rw [map_sub]
  exact sub_eq_sub_iff_add_eq_add.mpr (by
    rw [sub_eq_sub_iff_add_eq_add] at hc
    exact hc.symm.trans (add_comm _ _))

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
