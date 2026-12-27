/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Models
public import TopologyByExample.Theorems.CoreSymmetry.OneSided
public import TopologyByExample.Theorems.SparseTwin042
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Four independent factors

Take finite cyclic groups, the permutation group on three letters,
the product of countably many two-element groups, the infinite cyclic
group, and the direct sum with the one-sided topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CoreSymmetry

namespace HasModel

private abbrev Pair := Multiplicative (ZMod 2)

private theorem neutral : HasModel true true true true :=
  of_finite Pair (iff_of_true mul_comm rfl)

theorem permutations (a : Bool) : HasModel a true true true := by
  cases a
  · let X := Equiv.Perm (Fin 3)
    apply of_finite X
    refine iff_of_false ?_ Bool.false_ne_true
    intro h
    let p : X := Equiv.swap 0 1
    let q : X := Equiv.swap 1 2
    have := DFunLike.congr_fun (h p q) 0
    change p (q 0) = q (p 0) at this
    exact (show p (q 0) ≠ q (p 0) by decide) this
  · exact neutral

theorem cyclic (t : Bool) : HasModel true true t true := by
  cases t
  · let X := Multiplicative ℤ
    have : Countable X := Countable.of_equiv ℤ Multiplicative.ofAdd
    refine of_countable X (iff_of_true mul_comm rfl) (iff_of_false ?_ Bool.false_ne_true)
      (iff_of_true continuous_of_discreteTopology rfl)
    intro h
    obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp (h (Multiplicative.ofAdd 1))
    change n • (1 : ℤ) = 0 at he
    simp only [nsmul_eq_mul, mul_one, Nat.cast_eq_zero] at he
    omega
  · exact neutral

private theorem many : ¬Countable (ℕ → Pair) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Pair)
  obtain ⟨u, hu⟩ := exists_ne (1 : Pair)
  obtain ⟨n, hn⟩ := hf (fun k ↦ f k k * u)
  exact hu (mul_left_cancel ((congrFun hn n).symm.trans (mul_one _).symm))

theorem cantor (c : Bool) : HasModel true c true true := by
  cases c
  · have : ZeroDimensionalSpace (ℕ → Pair) :=
      OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
    refine ⟨ℕ → Pair, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, PolishSpaces.zeroDimensional_countableDimensional, inferInstance,
      iff_of_true mul_comm rfl, iff_of_false many Bool.false_ne_true, iff_of_true ?_ rfl,
      iff_of_true continuous_inv rfl⟩
    intro x
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨2, by decide, funext fun i ↦ ?_⟩
    rw [Pi.pow_apply]
    change (2 : ℕ) • (x i).toAdd = 0
    rw [nsmul_eq_mul, ZMod.natCast_self, zero_mul]
  · exact neutral

open OneSided

attribute [local instance] topology

theorem asymmetric (o : Bool) : HasModel true true true o := by
  cases o
  · let X := Multiplicative Cycles
    have hne : Nontrivial Cycles := by
      obtain ⟨x, _, hx⟩ := generator 1
      exact ⟨x, 0, fun h ↦ hx (by simpa [h] using OneSided.zero_mem 1)⟩
    have : Countable X := Countable.of_equiv Cycles Multiplicative.ofAdd
    have : T2Space X := hausdorff
    have := second_countable
    have := continuous_addition
    refine of_countable X (iff_of_true mul_comm rfl) (iff_of_true ?_ rfl)
      (iff_of_false discontinuous Bool.false_ne_true)
    intro x
    exact isOfFinOrder_iff_pow_eq_one.mpr (torsion x.toAdd)
  · exact neutral

/-- All sixteen assignments of the four laws are realized. -/
theorem all (a c t o : Bool) : HasModel a c t o := by
  simpa only [Bool.true_and, Bool.and_true] using
    ((permutations a).prod (cantor c)).prod ((cyclic t).prod (asymmetric o))

end HasModel

end TopologyByExample.CoreSymmetry
