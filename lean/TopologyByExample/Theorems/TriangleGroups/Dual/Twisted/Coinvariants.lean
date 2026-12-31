/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Character
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Loops

/-!
# Coinvariants of the surface lattice

Every invariant homomorphism on the lattice induces a character
on the covering group invariant under conjugation. If this
character vanishes then the homomorphism vanishes: lift an edge
cycle and express its endpoints by differences of translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

theorem descend_mem {G S : Type} [Group G] [MulAction G S]
    (U : Submodule ℤ (Ch S)) (h : ∀ (g : G) x, atom (g • x) - atom x ∈ U)
    (z) (hz : descend G z = 0) : z ∈ U := by
  let p := push (fun i : Orbits G S ↦ i.out)
  have he : U.mkQ = U.mkQ.comp (p.comp (descend G)) := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, LinearMap.comp_apply, descend, push_atom]
    unfold p
    rw [push_atom, ← sub_eq_zero, ← map_sub]
    obtain ⟨g, hg⟩ := (orbitOf_eq G x (orbitOf G x).out).mp (Quotient.out_eq _).symm
    apply (Submodule.Quotient.mk_eq_zero _).mpr
    have hx := h g (orbitOf G x).out
    rw [hg] at hx
    exact hx
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change U.mkQ z = 0
  rw [he, LinearMap.comp_apply, LinearMap.comp_apply, hz, map_zero, map_zero]

namespace Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t) {A : Type} [AddCommGroup A]

theorem loop_action (g : t.D) (k : L.K) :
    L.loop (conjugate L.K g k) = L.action g (L.loop k) := by
  symm
  rw [loop, ← π_equivariant]
  apply L.path_class _ (g • origin t) (a := push (g • ·) (L.walk k (origin t)))
  · rw [inc_equivariant, ← walk_proj, a₁, orbitRep_descend]
  have ht (x) : d₁ t (push (g • ·) x) = push (g • ·) (d₁ t x) := tr_d₁ g x
  rw [ht, walk_ends, map_sub, push_atom, push_atom]
  change atom (g • k.val • origin t) - _ =
    atom ((g * k.val * g⁻¹) • g • origin t) - _
  rw [mul_smul, inv_smul_smul, mul_smul]

theorem loop_generate (f : L.V →ₗ[ℤ] A) (h : ∀ k, f (L.loop k) = 0) (v) : f v = 0 := by
  obtain ⟨z, rfl⟩ := L.onto v
  obtain ⟨a, ha⟩ := descend_surjective L.K (L.inc z)
  let U := (((LinearMap.ker (f.comp L.π)).map L.inc).comap (descend L.K)).map (d₁ t)
  have he (k : L.K) (x : Vertex t) : atom (k • x) - atom x ∈ U := by
    refine ⟨L.walk k x, ⟨L.circuit k x, ?_, (L.walk_proj k x).symm⟩, L.walk_ends k x⟩
    change f (L.π (L.circuit k x)) = 0
    rw [L.path_class k x (L.walk_proj k x) (L.walk_ends k x), h]
  have hd : descend L.K (d₁ t a) = 0 := by rw [← ends_proj, ha, ends_inc]
  obtain ⟨b, hb, heq⟩ := descend_mem U he _ hd
  obtain ⟨w, hw, hwb⟩ := hb
  rw [L.class_eq ha hwb.symm heq.symm]
  exact hw

theorem coinvariants (hr : ⁅(⊤ : Subgroup t.D), L.K⁆ = L.K)
    (f : L.V →ₗ[ℤ] A) (h : ∀ g x, f (L.action g x) = f x) (v) : f v = 0 := by
  apply L.loop_generate f _ v
  apply character_zero L.K hr (fun k ↦ f (L.loop k))
  · intro k l
    rw [loop_mul, map_add]
  intro g k
  rw [loop_action, h]

end Surface

end TopologyByExample.TriangleGroups.Dual.Twisted
