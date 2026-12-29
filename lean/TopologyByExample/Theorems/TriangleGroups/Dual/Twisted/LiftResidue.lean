/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Generators
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Affine
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Cancellation

/-!
# Lifting crossed homomorphisms from a reduction

Correct the norm defects one rotation at a time, using that
each fixed vector is a norm. Then correct the product defect by
differences in the first two rotations, preserving all three norms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {A : Type} [AddCommGroup A] {t : Signature} {a : Rep t.D A}

/-- Every crossed homomorphism modulo a nonzero integer lifts integrally. -/
def LiftsModulo {G : Type} [Group G] (b : Rep G A) : Prop :=
  ∀ m, m ≠ 0 → ∀ f, Crossed (reduced b m) f →
    ∃ g, Crossed b g ∧ ∀ x, reduce A m (g x) = f x

variable [Module.IsTorsionFree ℤ A]

theorem Conditions.norm_lift (h : Conditions a) (m : ℤ) (hm : m ≠ 0) (i : Fin 3)
    (v) (hv : norm (reduced a m) (t.rot i) (t.n i) v = 0) :
    ∃ x, reduce A m x = v ∧ norm a (t.rot i) (t.n i) x = 0 := by
  obtain ⟨x, hx⟩ := (multiples A m).mkQ_surjective v
  change reduce A m x = v at hx
  rw [← hx, ← (reduce_equivariant a m).norm_apply, reduce_zero] at hv
  obtain ⟨y, hy⟩ := hv
  have he : a (t.rot i) y = y := by
    apply sub_eq_zero.mp
    apply (smul_eq_zero_iff_right hm).mp
    rw [smul_sub, ← map_smul, hy, norm_fixed a (t.rot_pow i), sub_self]
  obtain ⟨z, hz⟩ := h.norms i y he
  refine ⟨x - m • z, ?_, ?_⟩
  · rw [map_sub, reduce_smul, sub_zero, hx]
  rw [map_sub, map_smul, hz, hy, sub_self]

theorem Conditions.lifts (h : Conditions a) : LiftsModulo a := by
  intro m hm f hf
  obtain ⟨u, hu, nu⟩ := h.norm_lift m hm 0 _ (hf.rotation 0)
  obtain ⟨v, hv, nv⟩ := h.norm_lift m hm 1 _ (hf.rotation 1)
  obtain ⟨w, hw, nw⟩ := h.norm_lift m hm 2 _ (hf.rotation 2)
  have hp : reduce A m (u + a (t.rot 0) v + a (t.rot 0 * t.rot 1) w) = 0 := by
    rw [map_add, map_add, hu, reduce_equivariant a m, reduce_equivariant a m, hv, hw]
    exact hf.product
  obtain ⟨z, hz⟩ := (reduce_zero _ _).mp hp
  obtain ⟨x, y, he⟩ := NoCoinvariants.differences h.coinvariants z
  let u' := u - m • (a (t.rot 0) x - x)
  let v' := v - m • (a (t.rot 1) y - y)
  have h₀ : norm a (t.rot 0) (t.n 0) u' = 0 := by
    unfold u'
    rw [map_sub, map_smul, nu, norm_difference _ (t.rot_pow _), smul_zero, sub_zero]
  have h₁ : norm a (t.rot 1) (t.n 1) v' = 0 := by
    unfold v'
    rw [map_sub, map_smul, nv, norm_difference _ (t.rot_pow _), smul_zero, sub_zero]
  have ht : u' + a (t.rot 0) v' + a (t.rot 0 * t.rot 1) w = 0 := by
    unfold u' v'
    rw [map_sub, map_smul, sub_add_sub_comm, ← smul_add, he, hz]
    abel
  obtain ⟨g, hg, hx, hy⟩ := crossed_exists a u' v' w h₀ h₁ nw ht
  refine ⟨g, hg, ?_⟩
  have eq : reduce A m ∘ g = f := by
    apply (hg.post (reduce_equivariant a m)).ext hf
    · rw [Function.comp_apply, hx]
      unfold u'
      rw [map_sub, reduce_smul, sub_zero, hu]
    rw [Function.comp_apply, hy]
    unfold v'
    rw [map_sub, reduce_smul, sub_zero, hv]
  exact congrFun eq

theorem Conditions.lifts_pre {G : Type} [Group G] {p : G →* t.D} (h : Conditions a)
    (hp : Function.Surjective p) (hi : Independent p a) : LiftsModulo (a.comp p) := by
  intro m hm f hf
  have hf' : Crossed ((reduced a m).comp p) f := hf
  obtain ⟨b, hb, he⟩ := hf'.factor hp (hi.reduced m) (h.fixed m)
  obtain ⟨g, hg, hv⟩ := h.lifts m hm b hb
  exact ⟨g ∘ p, hg.pre p, fun x ↦ (hv (p x)).trans (he x).symm⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
