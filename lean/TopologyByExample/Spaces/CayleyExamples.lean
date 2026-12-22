/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyAction
public import TopologyByExample.Spaces.CayleyTopology
public import TopologyByExample.Spaces.CayleyWeak
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement

/-!
# Infinite groups for the Cayley network

Use additive groups of numbers or binary sequences. A direct product with
the permutations of three letters supplies a noncommutative variant of
each, preserving cardinality and torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


open Cardinal Equiv

/-- The infinite cyclic group. -/
abbrev Cyclic := Multiplicative ℤ

/-- The group of finite binary supports. -/
abbrev FiniteSupports := Multiplicative (ℕ →₀ ZMod 2)

/-- The additive real group. -/
abbrev Reals := Multiplicative ℝ

/-- The group of all binary sequences. -/
abbrev Sequences := Multiplicative (ℕ → ZMod 2)

/-- The smallest nonabelian finite group. -/
abbrev Triangle := Perm (Fin 3)

instance : Countable Cyclic := .of_equiv ℤ Multiplicative.ofAdd
instance : Countable FiniteSupports := .of_equiv (ℕ →₀ ZMod 2) Multiplicative.ofAdd

instance : Fits Reals := ⟨mk_real.le⟩

instance : Uncountable Reals := Multiplicative.ofAdd.injective.uncountable

private theorem sequences_card : #Sequences = 𝔠 := by
  change #(ℕ → ZMod 2) = 𝔠
  rw [mk_arrow, lift_id, lift_id, mk_denumerable ℕ, mk_fintype, ZMod.card]
  rfl

instance : Fits Sequences := ⟨sequences_card.le⟩

instance : Uncountable Sequences :=
  aleph0_lt_mk_iff.mp (sequences_card.symm ▸ aleph0_lt_continuum)

instance {A : Type} [Fits A] : Fits (A × Triangle) := by
  constructor
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (Fits.bound (A := A)) (Fits.bound (A := Triangle))).trans
    continuum_mul_self.le

/-- Every element has some finite positive order. -/
abbrev Periodic (G : Type) [Group G] := ∀ a : G, ∃ k : ℕ, 0 < k ∧ a ^ k = 1

/-- Some element has no finite positive order. -/
abbrev AperiodicElement (G : Type) [Group G] := ∃ a : G, ∀ k : ℕ, 0 < k → a ^ k ≠ 1

theorem cyclic_order : AperiodicElement Cyclic := by
  refine ⟨Multiplicative.ofAdd (1 : ℤ), fun k hk h ↦ ?_⟩
  have he := congrArg Multiplicative.toAdd h
  simp only [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_one,
    toAdd_one] at he
  exact hk.ne' (Int.ofNat_eq_zero.mp he)

theorem reals_order : AperiodicElement Reals := by
  refine ⟨Multiplicative.ofAdd (1 : ℝ), fun k hk h ↦ ?_⟩
  have he := congrArg Multiplicative.toAdd h
  simp only [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_one,
    toAdd_one, Nat.cast_eq_zero] at he
  exact hk.ne' he

theorem supports_order : Periodic FiniteSupports := by
  intro a
  refine ⟨2, by decide, ?_⟩
  rw [pow_two]
  apply Multiplicative.toAdd.injective
  rw [toAdd_mul, toAdd_one]
  ext i
  rw [Finsupp.add_apply, Finsupp.zero_apply]
  exact (by decide : ∀ x : ZMod 2, x + x = 0) _

theorem sequences_order : Periodic Sequences := by
  intro a
  refine ⟨2, by decide, ?_⟩
  rw [pow_two]
  apply Multiplicative.toAdd.injective
  rw [toAdd_mul, toAdd_one]
  funext i
  exact (by decide : ∀ x : ZMod 2, x + x = 0) _

variable (G : Type) [Group G]

theorem withTriangle_order (ht : Periodic G) : Periodic (G × Triangle) := by
  rintro ⟨a, b⟩
  obtain ⟨k, hk, he⟩ := ht a
  refine ⟨k * orderOf b, Nat.mul_pos hk (orderOf_pos b), Prod.ext ?_ ?_⟩
  · change a ^ (k * orderOf b) = 1
    rw [pow_mul, he, one_pow]
  · change b ^ (k * orderOf b) = 1
    rw [mul_comm k, pow_mul, pow_orderOf_eq_one, one_pow]

theorem withTriangle_infiniteOrder (ht : AperiodicElement G) :
    AperiodicElement (G × Triangle) := by
  obtain ⟨a, ha⟩ := ht
  refine ⟨(a, 1), fun k hk h ↦ ha k hk ?_⟩
  exact congrArg Prod.fst h

theorem withTriangle_noncommuting : ∃ a b : G × Triangle, a * b ≠ b * a := by
  refine ⟨(1, swap 0 1), (1, swap 1 2), fun h ↦ ?_⟩
  have he := congrArg (fun p : G × Triangle ↦ p.2 0) h
  exact (by decide : swap (0 : Fin 3) 1 (swap 1 2 0) ≠ swap 1 2 (swap 0 1 0)) he

end TopologyByExample.Cayley
