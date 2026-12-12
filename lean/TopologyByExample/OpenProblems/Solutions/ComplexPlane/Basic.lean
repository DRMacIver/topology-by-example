/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Projectivization
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# The coordinate line in the complex projective plane

Use homogeneous coordinates in which the first coordinate vanishes on the line at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open Projectivization

/-- The complex projective line. -/
abbrev Line := ℙ ℂ (Fin 2 → ℂ)

/-- The complex projective plane. -/
abbrev Plane := ℙ ℂ (Fin 3 → ℂ)

/-- Insert a leading zero in homogeneous coordinates. -/
def insertZero : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 3 → ℂ) where
  toFun v := ![0, v 0, v 1]
  map_add' v w := by ext i; fin_cases i <;> simp
  map_smul' a v := by ext i; fin_cases i <;> simp

theorem insertZero_injective : Function.Injective insertZero := by
  intro v w h
  have h₁ := congrFun h 1
  have h₂ := congrFun h 2
  funext i
  fin_cases i
  · exact h₁
  · exact h₂

/-- Inclusion of the projective line. -/
def incl : C(Line, Plane) :=
  ⟨Projectivization.map insertZero insertZero_injective,
    continuous_map insertZero_injective insertZero.continuous_of_finiteDimensional⟩

theorem incl_injective : Function.Injective incl :=
  map_injective insertZero insertZero_injective

/-- The line at infinity. -/
def A : Set Plane := range incl

theorem mk_mem_A_iff (v : Fin 3 → ℂ) (hv : v ≠ 0) :
    mk ℂ v hv ∈ A ↔ v 0 = 0 := by
  constructor
  · rintro ⟨p, hp⟩
    rw [← mk_rep p] at hp
    dsimp only [incl, ContinuousMap.coe_mk] at hp
    rw [map_mk, eq_comm, mk_eq_mk_iff'] at hp
    obtain ⟨a, rfl⟩ := hp
    exact mul_zero a
  · intro h
    let w : Fin 2 → ℂ := ![v 1, v 2]
    have e : insertZero w = v := by
      funext i
      fin_cases i
      · exact h.symm
      · rfl
      · rfl
    have hw : w ≠ 0 := fun he ↦ hv (by rw [← e, he, map_zero])
    refine ⟨mk ℂ w hw, ?_⟩
    dsimp only [incl, ContinuousMap.coe_mk]
    rw [map_mk, mk_eq_mk_iff']
    exact ⟨1, by rw [one_smul, e]⟩

theorem mem_A_iff (p : Plane) : p ∈ A ↔ p.rep 0 = 0 := by
  simpa only [mk_rep] using mk_mem_A_iff p.rep p.rep_ne_zero

end TopologyByExample.ComplexPlane
