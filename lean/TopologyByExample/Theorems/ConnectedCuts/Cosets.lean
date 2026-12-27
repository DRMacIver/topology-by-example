/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Unions

/-!
# Products and translates of the subspace indicators

Products of two generators come from intersections. A nontrivial
translate of a subspace is the difference of two nested subspaces
because the scalar field has two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem code_mul (L M : Flat) : code L * code M = code (L ⊓ M) := by
  classical
  funext i
  rw [Pi.mul_apply, code_apply, code_apply, code_apply, Submodule.mem_inf]
  by_cases hl : i.val ∈ L <;> by_cases hm : i.val ∈ M <;> simp [hl, hm]

theorem code_mul_mem {f : Bits} (hf : f ∈ ring) (L : Flat) : code L * f ∈ ring := by
  obtain ⟨n, hn⟩ := mem_ring_iff.mp hf
  clear hf
  induction n generalizing f with
  | zero =>
    rw [show f = 0 from hn, mul_zero]
    exact ring.zero_mem
  | succ n ih =>
    obtain ⟨M, g, hg, rfl⟩ := hn
    rw [mul_add, code_mul]
    exact ring.add_mem (code_mem _) (ih hg)

theorem mul_mem_ring {f g : Bits} (hf : f ∈ ring) (hg : g ∈ ring) : f * g ∈ ring := by
  obtain ⟨n, hn⟩ := mem_ring_iff.mp hf
  clear hf
  induction n generalizing f with
  | zero =>
    rw [show f = 0 from hn, zero_mul]
    exact ring.zero_mem
  | succ n ih =>
    obtain ⟨L, h, hh, rfl⟩ := hn
    rw [add_mul]
    exact ring.add_mem (code_mul_mem hg L) (ih hh)

/-- Adjoin one vector to a subspace of a Boolean vector space. -/
def enlarge (L : Flat) (a : V) : Flat where
  carrier := {x | x ∈ L ∨ x + a ∈ L}
  zero_mem' := .inl L.zero_mem
  add_mem' := by
    rintro x y (hx | hx) (hy | hy)
    · exact .inl (L.add_mem hx hy)
    · exact .inr (by rw [add_assoc]; exact L.add_mem hx hy)
    · exact .inr (by rw [add_right_comm]; exact L.add_mem hx hy)
    · have h := L.add_mem hx hy
      rw [add_add_add_comm, ZModModule.add_self, add_zero] at h
      exact .inl h
  smul_mem' := by
    intro c x hx
    rcases bit_cases c with rfl | rfl
    · rw [zero_smul]
      exact .inl L.zero_mem
    · rwa [one_smul]

/-- Indicators of all affine cosets, restricted to nonzero vectors. -/
theorem coset_mem (L : Flat) (a : V) : mark {x | x.val + a ∈ L} ∈ ring := by
  classical
  by_cases ha : a ∈ L
  · have he : mark {x | x.val + a ∈ L} = code L := by
      funext x
      rw [mark_apply, code_apply, mem_ofPred_eq]
      simp only [L.add_mem_iff_left ha]
    exact he ▸ code_mem L
  have he : mark {x | x.val + a ∈ L} = code (enlarge L a) + code L := by
    funext x
    rw [mark_apply, Pi.add_apply, code_apply, code_apply, mem_ofPred_eq]
    have hm : x.val ∈ enlarge L a ↔ x.val ∈ L ∨ x.val + a ∈ L := Iff.rfl
    by_cases hx : x.val ∈ L
    · have hn : x.val + a ∉ L := fun h ↦ ha ((L.add_mem_iff_right hx).mp h)
      simp [hm, hx, hn, ZModModule.add_self]
    · simp [hm, hx]
  rw [he]
  exact ring.add_mem (code_mem _) (code_mem _)

end TopologyByExample.ConnectedCuts.Boolean
