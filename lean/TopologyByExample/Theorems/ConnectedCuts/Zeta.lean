/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BooleanCube
public import Mathlib.Data.Finset.Interval

/-!
# The binary zeta transform

Summing a binary array over each downset of finite subsets is its own
inverse. After the second summation, a strict lower subset contributes
an even number of copies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- Binary arrays indexed by finite sets of variables. -/
abbrev Array := Finset ℕ → Scalar

/-- The sum over the subsets of a finite set. -/
def zeta : Array →+ Array where
  toFun a s := ∑ t ∈ s.powerset, a t
  map_zero' := by ext; simp
  map_add' := by
    intro a b
    ext
    exact Finset.sum_add_distrib

theorem zeta_apply (a : Array) (s : Finset ℕ) : zeta a s = ∑ t ∈ s.powerset, a t := rfl

theorem zeta_on_larger {s t : Finset ℕ} (h : t ⊆ s) (a : Array) :
    zeta a t = ∑ u ∈ s.powerset, if u ⊆ t then a u else 0 := by
  rw [← Finset.sum_filter, zeta_apply]
  congr 1
  ext u
  rw [Finset.mem_filter, Finset.mem_powerset, Finset.mem_powerset]
  exact ⟨fun hu ↦ ⟨hu.trans h, hu⟩, And.right⟩

theorem even_power (a : Scalar) {k : ℕ} (h : k ≠ 0) : (2 ^ k : ℕ) • a = 0 := by
  rw [nsmul_eq_mul, Nat.cast_pow, ZMod.natCast_self, zero_pow h, zero_mul]

theorem zeta_twice (a : Array) (s : Finset ℕ) : zeta (zeta a) s = a s := by
  rw [zeta_apply]
  have he : ∑ t ∈ s.powerset, zeta a t =
      ∑ t ∈ s.powerset, ∑ u ∈ s.powerset, if u ⊆ t then a u else 0 :=
    Finset.sum_congr rfl fun t ht ↦ zeta_on_larger (Finset.mem_powerset.mp ht) a
  rw [he, Finset.sum_comm, Finset.sum_eq_single_of_mem s (Finset.mem_powerset.mpr le_rfl)]
  · rw [← Finset.sum_filter]
    have hs : s.powerset.filter (s ⊆ ·) = {s} := by
      ext t
      rw [Finset.mem_filter, Finset.mem_powerset, Finset.mem_singleton]
      exact ⟨fun h ↦ Finset.Subset.antisymm h.1 h.2, by rintro rfl; exact ⟨le_rfl, le_rfl⟩⟩
    rw [hs, Finset.sum_singleton]
  · intro u hu hn
    have h := Finset.mem_powerset.mp hu
    have he' : s.powerset.filter (u ⊆ ·) = Finset.Icc u s := by
      ext t
      rw [Finset.mem_filter, Finset.mem_powerset, Finset.mem_Icc]
      exact and_comm
    rw [← Finset.sum_filter, he', Finset.sum_const, Finset.card_Icc_finset h]
    exact even_power _ (fun he ↦ hn (Finset.eq_of_subset_of_card_le h
      (Nat.sub_eq_zero_iff_le.mp he)))

/-- Coefficients in the algebraic normal form of a binary function. -/
def coeff : Full →+ Array where
  toFun f := zeta (f ∘ vector)
  map_zero' := map_zero zeta
  map_add' f g := map_add zeta (f ∘ vector) (g ∘ vector)

/-- Read the coefficients as a function on the direct sum. -/
def read : Array →+ Full where
  toFun a x := zeta a x.support
  map_zero' := by ext; rw [map_zero]; rfl
  map_add' := by intro a b; ext; rw [map_add]; rfl

theorem read_coeff (f : Full) : read (coeff f) = f := by
  funext x
  change zeta (zeta (f ∘ vector)) x.support = _
  rw [zeta_twice, comp_apply, vector_support]

theorem coeff_read (a : Array) : coeff (read a) = a := by
  funext s
  exact zeta_twice a s

end Moment

end TopologyByExample.ConnectedCuts.Boolean
