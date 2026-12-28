/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMorePermutations
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Algebra.Group.Equiv.Defs

/-!
# Point stabilizers, noncommutation and infinite order

A pair of unused positions can be exchanged at any given point.
Overlapping transpositions do not commute, and the bilateral shift
on the integers gives infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I} [Infinite I]

theorem point_stabilizers (x : Mixed G L) :
    ∃ e : Mixed G L ≃ₜ Mixed G L, e x = x ∧ e ≠ Homeomorph.refl _ := by
  obtain ⟨c⟩ := countable_coordinates (L := L) (D := ℕ)
  have hf := (supp_finite x).preimage c.index.injective.injOn
  obtain ⟨i, hi⟩ := hf.infinite_compl.nonempty
  obtain ⟨j, hj⟩ := (hf.insert i).infinite_compl.nonempty
  have hji : j ≠ i := fun h ↦ hj (.inl h)
  have h₁ : x.val (c.index i) = base G L (c.index i) := not_ne_iff.mp hi
  have h₂ : x.val (c.index j) = base G L (c.index j) :=
    not_ne_iff.mp fun hn ↦ hj (.inr hn)
  have hs : x.val (c.index i) = x.val (c.index j) := by rw [h₁, h₂, base, base, c.same i j]
  refine ⟨c.perm G (Equiv.swap i j), ?_, fun h ↦ ?_⟩
  · apply Subtype.ext
    funext k
    by_cases hk : k ∈ range c.index
    · obtain ⟨p, rfl⟩ := hk
      rw [c.perm_at]
      by_cases hp : p = i
      · rw [hp, Equiv.swap_apply_left, hs]
      by_cases hq : p = j
      · rw [hq, Equiv.swap_apply_right, hs]
      rw [Equiv.swap_apply_of_ne_of_ne hp hq]
    exact c.perm_off _ _ hk
  · rw [← c.perm_refl] at h
    have he := DFunLike.congr_fun (c.perm_injective h) i
    exact hji ((Equiv.swap_apply_left i j).symm.trans he)

theorem nonabelian : ¬AbelianHomeomorphismGroup (Mixed G L) := by
  obtain ⟨c⟩ := countable_coordinates (L := L) (D := ℕ)
  intro h
  have he := h.out (c.perm G (Equiv.swap 0 1)) (c.perm G (Equiv.swap 1 2))
  rw [c.perm_trans, c.perm_trans] at he
  have hn := DFunLike.congr_fun (c.perm_injective he) 0
  exact absurd (show 1 = (2 : ℕ) from hn) (by decide)

theorem infinite_order : ¬TorsionHomeomorphismGroup (Mixed G L) := by
  obtain ⟨c⟩ := countable_coordinates (L := L) (D := ℤ)
  let f := c.perm G (Equiv.addRight (1 : ℤ))
  let x := flipped G L (finite_singleton (c.index 0))
  have h (n : ℕ) (k : ℤ) :
      (f^[n] x) ∈ moved G L (c.index k) ↔ x ∈ moved G L (c.index (k + n)) := by
    induction n generalizing k with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', c.perm_moved, ih]
      simp [add_assoc, add_comm (1 : ℤ)]
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out f
  have h₀ := h n 0
  rw [he, id_eq, zero_add] at h₀
  have hm := h₀.mp ((flipped_moved _).mpr (mem_singleton _))
  have hn' : (n : ℤ) = 0 := c.index.injective (mem_singleton_iff.mp ((flipped_moved _).mp hm))
  exact hn.ne' (by exact_mod_cast hn')

end TopologyByExample.WeakProduct.Switch
