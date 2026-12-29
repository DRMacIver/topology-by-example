/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwappedPair.Cochain
public import TopologyByExample.Theorems.SwappedPair.Fillings
import Mathlib.Tactic.Abel

/-!
# A nonzero class in degree two of the coinvariants

The twisted functional on one-chains gives a functional on two-chains
by composing with the boundary. It vanishes on boundaries and on differences
of translates, and reads the skew part of the cocycle on the alternating
filling of the swapped pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SwappedPair

open CWComplexes.CyclicChains Finsupp

universe u

variable {G : Type u} [Group G] (D : SwappedPair G)

include D

/-- The first four terms of a free resolution suffice to exhibit the
nonzero element killed by two after passing to coinvariants. -/
theorem resolution_torsion
    (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
    (dd : ∀ n z, d n (d (n + 1) z) = 0)
    (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
    (h₀ : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))
    (p : A 0) :
    ∃ z : A 2 →₀ ℤ, d 1 z ∈ rels (⊤ : Subgroup G) (A 1) ∧
      z ∉ negligible (d 2) G ∧ 2 • z ∈ negligible (d 2) G := by
  have he (g : G) : translate g (single p 1) - single p 1 ∈ LinearMap.range (d 0) := by
    rw [h₀, map_sub]
    simp [translate, augmentation]
  choose a ha using he
  have triangle (g h : G) :
      a g + translate g (a h) - a (g * h) ∈ LinearMap.range (d 1) := by
    apply hp 0
    rw [map_sub, map_add, de, ha, ha, ha, map_sub, translate_mul]
    abel
  choose P hP using triangle
  obtain ⟨hc, ht⟩ := D.alternating_filling (d 1) (d 2) (de 1) (hp 1) a P hP
  refine ⟨_, hc, ?_, ht⟩
  obtain ⟨L, hL, hk⟩ := D.twisted_functional p (d 0) (de 0)
    (fun z ↦ (h₀ _).mp ⟨z, rfl⟩)
  have vanish : negligible (d 2) G ≤ LinearMap.ker (L.comp (d 1)) := by
    apply sup_le
    · apply Submodule.span_le.mpr
      rintro _ ⟨g, -, z, rfl⟩
      change L (d 1 (translate g z - z)) = 0
      rw [map_sub, de, map_sub, hL g _ (dd 0 z), sub_self]
    · rintro _ ⟨z, rfl⟩
      change L (d 1 (d 2 z)) = 0
      rw [dd, map_zero]
  intro hz
  have h : L (d 1 (P D.x D.y - P D.y D.x)) = 0 := vanish hz
  rw [map_sub, hP, hP, D.commute, map_sub, sub_eq_zero, map_sub, map_sub,
    sub_left_inj, map_add, map_add, hk _ _ _ (ha D.y), hk _ _ _ (ha D.x),
    ← add_assoc, ← add_assoc, add_comm (L (a D.y)) (L (a D.x)), add_right_inj] at h
  exact D.detect h

end TopologyByExample.SwappedPair
