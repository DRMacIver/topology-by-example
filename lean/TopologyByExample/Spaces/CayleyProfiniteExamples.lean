/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyProfiniteAction
public import TopologyByExample.Spaces.CayleyExamples
public import Mathlib.Topology.Instances.ZMod

/-!
# Profinite groups of bounded and unbounded exponent

Take all the binary sequences for exponent two, or the product of
cyclic groups of orders two, three, four and so on for a group
containing an element of infinite order. As before, a direct factor
of order six supplies the nonabelian examples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact.Profinite

/-- The product of one cyclic group of every order at least two. -/
abbrev CyclicProduct := Multiplicative ((n : ℕ) → ZMod (n + 2))

instance : Uncountable CyclicProduct := by
  have := uncountable_bits
  let f (s : Bits) : CyclicProduct := Multiplicative.ofAdd fun n ↦ if s n then 1 else 0
  have hf : Injective f := by
    intro s t h
    funext n
    have : Fact (1 < n + 2) := ⟨by omega⟩
    have ht : (if s n then 1 else 0 : ZMod (n + 2)) = (if t n then 1 else 0) :=
      congrFun (congrArg Multiplicative.toAdd h) n
    cases hs : s n <;> cases hk : t n <;> simp [hs, hk] at ht ⊢
  exact hf.uncountable

theorem cyclicProduct_order : AperiodicElement CyclicProduct := by
  refine ⟨Multiplicative.ofAdd (fun _ ↦ 1), fun k hk h ↦ ?_⟩
  have he := congrArg Multiplicative.toAdd h
  rw [toAdd_pow, toAdd_one, toAdd_ofAdd] at he
  have hq : k • (1 : ZMod (k + 2)) = 0 := congrFun he k
  rw [nsmul_eq_mul, mul_one, ZMod.natCast_eq_zero_iff] at hq
  exact (Nat.not_le_of_lt (Nat.lt_add_of_pos_right (by decide : 0 < 2))) (Nat.le_of_dvd hk hq)

/-- The group of permutations of three letters with the discrete topology. -/
def DiscreteTriangle := Triangle

instance : Group DiscreteTriangle := inferInstanceAs (Group Triangle)

instance : Finite DiscreteTriangle := inferInstanceAs (Finite Triangle)

instance : TopologicalSpace DiscreteTriangle := ⊥

instance : DiscreteTopology DiscreteTriangle := ⟨rfl⟩

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

theorem homeo_finite [Finite G] : FiniteHomeomorphismGroup (Space G n) :=
  ⟨Finite.of_surjective _ (shift_surjective G n)⟩

theorem homeo_nontrivial [Nontrivial G] : ¬RigidSpace (Space G n) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  exact hab (shift_injective G n ((h.out _).trans (h.out _).symm))

end TopologyByExample.Cayley.Compact.Profinite
