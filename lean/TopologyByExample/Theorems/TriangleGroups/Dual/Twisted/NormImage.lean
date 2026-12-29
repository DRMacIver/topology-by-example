/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Rotation
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Reduced
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed vectors are norms in surface homology

Lift a fixed class to a fixed edge cycle and take a preimage
under the edge norm. Its endpoints are a difference of translates.
A fixed vertex makes it possible to realize this difference by
the endpoints of a difference of edge chains. Subtracting the
latter leaves a cycle with the same norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t) (i : Fin 3)

theorem correct (w : L.F₁) (h : norm L.a₀ (t.rot i) (t.n i) (L.ends w) = 0) :
    ∃ e, L.ends (L.a₁ (t.rot i) e - e) = L.ends w := by
  let _ := orbitAction L.K (Vertex t)
  obtain ⟨x, hx⟩ := norm_kernel (lt_of_lt_of_le (by decide) (t.two i)) (t.rot_pow i) _ h
  change L.a₀ (t.rot i) x - x = L.ends w at hx
  obtain ⟨v, hv, he⟩ := L.vertex_fixed i
  have hs : L.sum (x - L.sum x • v) = 0 := by
    rw [map_sub, map_smul, he, smul_eq_mul, mul_one, sub_self]
  obtain ⟨e, hd⟩ := L.fill _ hs
  refine ⟨e, ?_⟩
  rw [map_sub, ends_equivariant, hd, map_sub, map_smul, hv, sub_sub_sub_cancel_right, hx]

theorem norm_image (v) (h : L.action (t.rot i) v = v) :
    ∃ u, norm L.action (t.rot i) (t.n i) u = v := by
  obtain ⟨z, hz, he⟩ := L.invariant_lift i _ h
  obtain ⟨w, hw⟩ := L.edge_norm i (L.inc z) (by rw [← inc_equivariant, he])
  have hd : norm L.a₀ (t.rot i) (t.n i) (L.ends w) = 0 := by
    rw [← L.ends_equivariant.norm_apply, hw, ends_inc]
  obtain ⟨e, he'⟩ := L.correct i w hd
  let y : L.Z := ⟨w - (L.a₁ (t.rot i) e - e), by
    rw [LinearMap.mem_ker, map_sub, he', sub_self]⟩
  refine ⟨L.π y, ?_⟩
  rw [← L.π_equivariant.norm_apply, ← hz]
  apply congrArg L.π
  apply L.Z.subtype_injective
  change L.inc _ = L.inc _
  rw [L.inc_equivariant.norm_apply, show L.inc y = w - (L.a₁ (t.rot i) e - e) from rfl,
    map_sub, norm_difference _ (t.rot_pow i), sub_zero, hw]

assert_standard_axioms norm_image
assert_standard_axioms fixed_modulo
assert_standard_axioms coinvariants

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
