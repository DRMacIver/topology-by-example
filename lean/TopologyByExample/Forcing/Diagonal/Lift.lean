/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Choice
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle

/-!
# The diagonal involution on the quotient order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {R S A x y F : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega
local notation "v" => read (genericSet P G)

variable {hG : IsGeneric P G}

local notation "U" => powersetIn (CTM.carrier (CTM.extend M P hG)) ω₀

/-- For every table, the selected output on its value agrees with the diagonal
reading of that table on a tail of the integers. -/
theorem Lift.agrees (f : Lift P A hG F) (a : Orbit.Action P ω₀ A)
    (hf : EventuallyFixed P A) (hr : R ∈ M.carrier) :
    ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → (n ∈ apply F (v R) ↔ n ∈ v (twist P.P A R)) := by
  have hm : v R ∈ U := (mem_powersetIn omega_mem).mpr
    ⟨read_mem (V := (M.extend P hG).carrier)
      (genericSet_mem_genericExtension P hG.toIsFilter)
      (subset_genericExtension P hG.one_mem hr), ZFSet.sep_subset⟩
  obtain ⟨S, hs, he, he'⟩ := f.chooses _ hm
  rw [← he']
  have h := below_twist a hf hG (mem_tables.mp hs).1 hr
  have h' := below_twist a hf hG hr (mem_tables.mp hs).1
  rw [he] at h h'
  exact (h (Below.refl _)).same (h' (Below.refl _))

/-- The induced map is an order automorphism. For surjectivity take any
table for the target, then use its twist as a name for a preimage. -/
theorem Lift.lifts (f : Lift P A hG F) (a : Orbit.Action P ω₀ A)
    (hf : EventuallyFixed P A) : LiftsOrderAut ω₀ U F := by
  constructor
  · intro x hx y hy x' _ y' _ hx' hy'
    obtain rfl := (pair_mem_iff_eq_apply f.func hx).mp hx'
    obtain rfl := (pair_mem_iff_eq_apply f.func hy).mp hy'
    obtain ⟨R, hr, rfl, hR⟩ := f.chooses _ hx
    obtain ⟨S, hs, rfl, hS⟩ := f.chooses _ hy
    rw [← hR, ← hS]
    exact (below_twist_iff a hf hG (mem_tables.mp hr).1 (mem_tables.mp hs).1).symm
  intro y hy
  obtain ⟨R, hr, rfl, -⟩ := f.chooses _ hy
  have hm := (mem_tables.mp (twist_mem (P := P) a.table (mem_tables.mp hr).1)).1
  have hx : v (twist P.P A R) ∈ U := (mem_powersetIn omega_mem).mpr
    ⟨read_mem (V := (M.extend P hG).carrier)
      (genericSet_mem_genericExtension P hG.toIsFilter)
      (subset_genericExtension P hG.one_mem hm), ZFSet.sep_subset⟩
  refine ⟨_, hx, _, apply_mem_codomain f.func hx, pair_apply_mem_of_isFunc f.func hx, ?_⟩
  have h := f.agrees a hf hm
  rwa [twice a hG] at h

end TopologyByExample.Forcing.Diagonal
