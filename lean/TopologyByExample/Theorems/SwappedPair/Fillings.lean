/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwappedPair.Cocycle
public import TopologyByExample.Theorems.AbelianCoinvariants
import Mathlib.Tactic.Abel

/-!
# Alternating fillings in degree two

A choice of paths from a vertex to all its translates gives triangular
cycles, hence fillings by exactness. Modulo boundaries and differences
of translates those fillings satisfy the cocycle identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SwappedPair

open CWComplexes.CyclicChains

variable {G E F K : Type*} [Group G] [MulAction G E] [MulAction G F]
  (d : (F →₀ ℤ) →ₗ[ℤ] (E →₀ ℤ)) (b : (K →₀ ℤ) →ₗ[ℤ] (F →₀ ℤ))

/-- Degree-two boundaries and differences of translates. -/
def negligible (G : Type*) [Group G] [MulAction G F] : Submodule ℤ (F →₀ ℤ) :=
  rels (⊤ : Subgroup G) F ⊔ LinearMap.range b

/-- The triangular fillings obey the cocycle law after projection. -/
theorem filling_cocycle
    (de : ∀ (g : G) z, d (translate g z) = translate g (d z))
    (exact : ∀ z, d z = 0 → z ∈ LinearMap.range b)
    (a : G → E →₀ ℤ) (P : G → G → F →₀ ℤ)
    (hP : ∀ g h, d (P g h) = a g + translate g (a h) - a (g * h)) :
    let Q := (negligible b G).mkQ
    ∀ g h k, Q (P g h) + Q (P (g * h) k) = Q (P g (h * k)) + Q (P h k) := by
  intro Q g h k
  have ht : Q (translate g (P h k)) = Q (P h k) := by
    rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact Submodule.mem_sup_left (diff_mem_rels (Subgroup.mem_top g) _)
  rw [← ht, ← map_add, ← map_add, ← sub_eq_zero, ← map_sub, Submodule.mkQ_apply,
    Submodule.Quotient.mk_eq_zero]
  apply Submodule.mem_sup_right
  apply exact
  rw [map_sub, map_add, map_add, de, hP, hP, hP, hP, map_sub, map_add, translate_mul,
    mul_assoc]
  abel

/-- The projected alternating filling is a cycle killed by two. -/
theorem alternating_filling (D : SwappedPair G)
    (de : ∀ (g : G) z, d (translate g z) = translate g (d z))
    (exact : ∀ z, d z = 0 → z ∈ LinearMap.range b)
    (a : G → E →₀ ℤ) (P : G → G → F →₀ ℤ)
    (hP : ∀ g h, d (P g h) = a g + translate g (a h) - a (g * h)) :
    d (P D.x D.y - P D.y D.x) ∈ rels (⊤ : Subgroup G) E ∧
      2 • (P D.x D.y - P D.y D.x) ∈ negligible b G := by
  constructor
  · rw [map_sub, hP, hP, D.commute]
    have hx := diff_mem_rels (Subgroup.mem_top D.x) (a D.y)
    have hy := diff_mem_rels (Subgroup.mem_top D.y) (a D.x)
    convert Submodule.sub_mem _ hx hy using 1
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply]
    abel
  · have h := D.two_nsmul_sub (fun g h ↦ (negligible b G).mkQ (P g h))
      (filling_cocycle d b de exact a P hP)
    rw [← map_sub, ← map_nsmul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at h
    exact h

end TopologyByExample.SwappedPair
