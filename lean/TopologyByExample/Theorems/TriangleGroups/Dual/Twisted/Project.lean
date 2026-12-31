/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Average
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Lattice

/-!
# An equivariant map from the edge module to first homology

Choose paths between each vertex and a base vertex. They give
a linear retraction to cycles, which we compose with the class
map and average over the finite quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

theorem retraction : ∃ r : L.F₁ →ₗ[ℤ] L.Z, ∀ z, r (L.inc z) = z := by
  let u := orbitOf L.K (origin t)
  have hv (v : Orbits L.K (Vertex t)) : ∃ x, L.ends x = atom v - atom u :=
    L.fill _ (by rw [map_sub, sum, aug_atom, aug_atom, sub_self])
  choose p hp using hv
  let d := lin p
  have hd (x) : L.ends (d x) = x - L.sum x • atom u := by
    induction x using chain_induction with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, add_smul, add_sub_add_comm]
    | term v k =>
      rw [map_smul, map_smul, map_smul, sum, aug_atom, smul_eq_mul, mul_one]
      unfold d
      rw [lin_atom, hp, smul_sub]
  have he (x) : x - d (L.ends x) ∈ L.Z := by
    rw [LinearMap.mem_ker, map_sub, hd, sum_ends, zero_smul, sub_zero, sub_self]
  refine ⟨(LinearMap.id - d.comp L.ends).codRestrict L.Z he, fun z ↦ ?_⟩
  exact Subtype.ext (show L.inc z - d (L.ends (L.inc z)) = L.inc z by
    rw [ends_inc, map_zero, sub_zero])

theorem edge_projection :
    ∃ (m : ℤ) (f : L.F₁ →ₗ[ℤ] L.V), 0 < m ∧ Equivariant L.a₁ L.action f ∧
      (∀ z, f (L.inc z) = m • L.π z) ∧ ∀ b, f (L.sides b) = 0 := by
  obtain ⟨r, hr⟩ := L.retraction
  let _ := Fintype.ofFinite (t.D ⧸ L.K)
  let a := via L.K L.a₁ (orbitRep_kernel L.K)
  let b := via L.K L.action L.action_ker
  let p := average a b (L.π.comp r)
  let m : ℤ := Nat.card (t.D ⧸ L.K)
  have hp (z) : p (L.inc z) = m • L.π z := by
    have h (g) : (L.π.comp r) (a g (L.inc z)) = b g ((L.π.comp r) (L.inc z)) := by
      induction g using QuotientGroup.induction_on with
      | _ g =>
        change L.π (r (L.a₁ g (L.inc z))) = L.action g (L.π (r (L.inc z)))
        rw [← inc_equivariant, hr, hr, π_equivariant]
    exact (average_on _ _ _ _ h).trans (by rw [LinearMap.comp_apply, hr])
  refine ⟨m, p, ?_, fun g x ↦ average_equivariant a b _ (QuotientGroup.mk g) x, hp,
    fun x ↦ ?_⟩
  · unfold m
    exact_mod_cast (show 0 < Nat.card (t.D ⧸ L.K) from Nat.card_pos)
  rw [← inc_bound, hp, π_bound, smul_zero]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
