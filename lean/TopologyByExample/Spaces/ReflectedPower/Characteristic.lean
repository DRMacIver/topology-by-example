/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Permutation
import Mathlib.Tactic.Group

/-!
# The fibre group is preserved by every endomorphism

Distinct slots have commuting images in each triangle group.
A nontrivial image in one slot would force another by transitivity.
The obstruction to commuting normal subgroups rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (N slot slots slot_apply commute_slot)

private theorem comm {A B : Type*} [Group A] [Group B] [Group.IsPerfect A]
    (f : A →* B) (x : A) : f x ∈ commutator B := by
  have h : f x ∈ (commutator A).map f := ⟨x, Group.IsPerfect.mem_commutator, rfl⟩
  rw [map_commutator_eq] at h
  exact commutator_mono le_top le_top h

theorem perfect_fibre : Group.IsPerfect N := by
  rw [Group.isPerfect_def, eq_top_iff]
  intro x _
  exact slots (P := (· ∈ commutator N)) (one_mem _) (fun i ↦ comm (slot i))
    (fun _ _ ↦ mul_mem) x

instance perfect_total : Group.IsPerfect TotalGroup := by
  have := perfect_fibre
  rw [Group.isPerfect_def, eq_top_iff]
  intro x _
  rw [← inl_left_mul_inr_right x]
  exact mul_mem (comm inl _) (comm inr _)

private theorem conjugate_slot (x : N) (i) (a : Letters.Gamma) :
    x * slot i a * x⁻¹ = slot i (x i * a * (x i)⁻¹) := by
  funext j
  by_cases h : j = i <;> simp [slot_apply, h]

theorem kill {A : Type} [Group A] (f : TotalGroup →* A)
    (h : NoCommutingPair A) (x : N) : f (inl x) = 1 := by
  have := perfect_fibre
  refine slots (P := fun z ↦ f (inl z) = 1) (by simp) ?_ ?_ x
  · intro i y
    obtain ⟨j, hj⟩ := exists_ne i
    obtain ⟨g, hg, _⟩ := PermutedPower.move i j hj.symm
    obtain ⟨d, hd⟩ := match_perm g
    rw [← hd] at hg
    let p := f.comp inl
    have hc (z) (hz : z ∈ p.range) :
        Commute (z * p (slot i y) * z⁻¹) (p (slot (ρ d i) y)) := by
      obtain ⟨w, rfl⟩ := hz
      rw [← map_mul, ← map_inv, ← map_mul, conjugate_slot]
      exact (commute_slot hg.symm _ _).map p
    rcases h p.range (Group.IsPerfect.range p) _ ⟨_, rfl⟩ _ ⟨_, rfl⟩ hc with a | b
    · exact a
    rw [← permute_slot, MonoidHom.comp_apply, inl_aut, map_mul, map_mul,
      map_inv, map_inv, mul_inv_eq_one, mul_eq_left] at b
    exact b
  intro a b ha hb
  rw [map_mul, map_mul, ha, hb, one_mul]

theorem normal (f : TotalGroup →* TotalGroup) (x : N) : (f (inl x)).right = 1 :=
  fibre.ext (kill (left.comp (rightHom.comp f)) Signature.first.rigid.normal x)
    (kill (right.comp (rightHom.comp f)) Signature.second.rigid.normal x)

/-- The induced endomorphism of the base group. -/
@[expose] def baseMap (f : TotalGroup →* TotalGroup) : Deck →* Deck :=
  (rightHom.comp f).comp inr

theorem right_eq (f : TotalGroup →* TotalGroup) (g : TotalGroup) :
    (f g).right = baseMap f g.right := by
  calc
    _ = (f (inl g.left * inr g.right)).right := by rw [inl_left_mul_inr_right]
    _ = _ := by rw [map_mul, mul_right, normal, one_mul]; rfl

end TopologyByExample.TriangleGroups.Reflected
