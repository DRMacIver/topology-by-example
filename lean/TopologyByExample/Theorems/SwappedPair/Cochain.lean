/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwappedPair.Cocycle
public import TopologyByExample.Theorems.AbelianCoinvariants
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Twisting a cochain on a free resolution

Equivariantly label the vertices by group elements. The cocycle then
measures the change in a linear functional on one-chains under translation.
The correction depends only on the boundary and vanishes on cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SwappedPair

open CWComplexes.CyclicChains Finsupp

variable {G V E : Type*} [Group G] [MulAction G V] [IsCancelSMul G V]
  [MulAction G E] [IsCancelSMul G E]

private theorem coordinates (G V : Type*) [Group G] [MulAction G V] [IsCancelSMul G V] :
    ∃ f : V → G, ∀ (g : G) v, f (g • v) = g * f v := by
  let q : V → MulAction.orbitRel.Quotient G V := Quotient.mk _
  have h (v : V) : ∃ g : G, g • (q v).out = v :=
    Quotient.eq.mp (Quotient.out_eq (q v)).symm
  choose f hf using h
  refine ⟨f, fun g v ↦ ?_⟩
  have he : q (g • v) = q v := Quotient.eq.mpr ⟨g, rfl⟩
  apply IsCancelSMul.right_cancel _ _ (q v).out
  rw [mul_smul, hf, ← he, hf]

variable (D : SwappedPair G)

/-- A functional on one-chains that is invariant on cycles and whose change
on a chain from the chosen vertex to its translate records the cocycle. -/
theorem twisted_functional (p : V) (d : (E →₀ ℤ) →ₗ[ℤ] (V →₀ ℤ))
    (de : ∀ (g : G) z, d (translate g z) = translate g (d z))
    (da : ∀ z, augmentation V (d z) = 0) :
    ∃ L : (E →₀ ℤ) →ₗ[ℤ] ZMod 2,
      (∀ (g : G) z, d z = 0 → L (translate g z) = L z) ∧
      ∀ (g h : G) z, d z = translate h (single p 1) - single p 1 →
        L (translate g z) = L z + D.c g h := by
  obtain ⟨f, hf⟩ := coordinates G V
  let r (v : V) := f v * (f p)⁻¹
  have hr (g : G) (v) : r (g • v) = g * r v := by simp [r, hf, mul_assoc]
  have hrp : r p = 1 := mul_inv_cancel _
  let A (g : G) := linearCombination ℤ fun v ↦ D.c g (r v)
  have hA (g h : G) (z : V →₀ ℤ) : A g (translate h z) + A h z =
      A (g * h) z + augmentation V z • D.c g h := by
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb =>
      rw [map_add, map_add, map_add, map_add, map_add, add_smul, add_add_add_comm, ha, hb,
        add_add_add_comm]
    | single v n =>
      simp only [translate, lmapDomain_apply, mapDomain_single, A, linearCombination_single,
        augmentation, lsum_single, LinearMap.id_apply, ← smul_add, hr]
      rw [← D.cocycle, add_comm (D.c g h)]
  obtain ⟨k, hk⟩ := coordinates G E
  let s (a : E) := (k a)⁻¹ • a
  have hs (g : G) (a : E) : s (g • a) = s a := by simp [s, hk, mul_smul]
  let L := linearCombination ℤ fun a : E ↦ A (k a) (d (single (s a) 1))
  have hL (g : G) (z : E →₀ ℤ) : L (translate g z) = L z + A g (d z) := by
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb =>
      rw [map_add, map_add, ha, hb, map_add, map_add, map_add, add_add_add_comm]
    | single a n =>
      have h := hA g (k a) (d (single (s a) 1))
      rw [da, zero_smul, add_zero, ← de] at h
      have he : translate (k a) (single (s a) 1) = single a 1 := by
        simp [translate, s]
      rw [he, add_comm] at h
      rw [show single a n = n • single a (1 : ℤ) by simp [Finsupp.smul_single]]
      simp only [map_smul, L, translate, lmapDomain_apply, mapDomain_single,
        linearCombination_single, one_smul, hk, hs, ← smul_add]
      exact congrArg (n • ·) h.symm
  refine ⟨L, fun g z hz ↦ ?_, fun g h z hz ↦ ?_⟩
  · rw [hL, hz, map_zero, add_zero]
  rw [hL, hz, map_sub]
  simp [A, translate, hr, hrp, D.unit]

end TopologyByExample.SwappedPair
