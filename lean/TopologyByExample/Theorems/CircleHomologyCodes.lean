/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleLoopCodes
public import TopologyByExample.Theorems.HomologyInjections
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.LinearAlgebra.Countable
import Mathlib.SetTheory.Cardinal.Free

/-!
# First homology detected by circle-valued maps

Suppose that at a point no one neighbourhood works for taking
continuous arguments of all circle-valued maps. For first countable,
locally path connected spaces, this puts a lower bound on the size of
the fundamental group. For path connected spaces the same bound holds
for integral and rational first homology by the Hurewicz theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function TopologicalSpace

namespace TopologyByExample

/-- A finitely generated fundamental group is countable. -/
theorem FinitelyGeneratedFundamentalGroupSpace.countable
    {X : Type*} [TopologicalSpace X]
    (h : FinitelyGeneratedFundamentalGroupSpace X) (x : X) : Countable (FundamentalGroup X x) := by
  obtain ⟨α, hα, f, hf⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp (h.out x)
  exact hf.countable

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
  [LocallyPathConnectedSpace X]

private theorem uncountable_binary : Uncountable (ℕ → Bool) := by
  constructor
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨i, hi⟩ := hf (fun j ↦ !(f j j))
  exact (by decide : ∀ b : Bool, b ≠ !b) (f i i) (congrFun hi i)

/-- If circle-valued maps have no common argument neighbourhoods,
at least one fundamental group is uncountable. -/
theorem exists_uncountable_fundamentalGroup_of_not_hasLocalArguments
    (h : ¬HasLocalArguments X) : ∃ x : X, Uncountable (FundamentalGroup X x) := by
  have := uncountable_binary
  obtain ⟨x, c, hc⟩ := exists_injective_abelianized_loops h
  have hi : Injective c := fun _ _ he ↦ hc 1 one_ne_zero
    (congrArg (fun y ↦ Group.Abelianization.of y ^ 1) he)
  exact ⟨x, hi.uncountable⟩

/-- Finite generation of the fundamental groups gives common argument neighbourhoods. -/
theorem hasLocalArguments_of_fg_fundamentalGroup
    (h : FinitelyGeneratedFundamentalGroupSpace X) : HasLocalArguments X := by
  by_contra hn
  obtain ⟨x, hx⟩ := exists_uncountable_fundamentalGroup_of_not_hasLocalArguments hn
  exact hx.not_countable (h.countable x)

variable [PathConnectedSpace X]

/-- Path connectedness lets us move the base point to any chosen point. -/
theorem uncountable_fundamentalGroup_of_not_hasLocalArguments (h : ¬HasLocalArguments X)
    (x : X) : Uncountable (FundamentalGroup X x) := by
  obtain ⟨y, hy⟩ := exists_uncountable_fundamentalGroup_of_not_hasLocalArguments h
  exact (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y x).injective.uncountable

/-- Binary sequences give distinct integral classes even after any positive scaling. -/
theorem exists_injective_firstHomology_of_not_hasLocalArguments (h : ¬HasLocalArguments X) :
    ∃ u : (ℕ → Bool) → SingularHomology ℤ X 1,
      ∀ n : ℕ, n ≠ 0 → Injective (fun a ↦ n • u a) := by
  obtain ⟨x, c, hc⟩ := exists_injective_abelianized_loops h
  let e := hurewiczH1 x
  refine ⟨fun a ↦ (e (Group.Abelianization.of (c a))).toAdd, fun n hn a b hab ↦ ?_⟩
  apply hc n hn
  apply e.injective
  apply Multiplicative.toAdd.injective
  simpa only [map_pow, toAdd_pow] using hab

/-- In particular, integral first homology is uncountable. -/
theorem uncountable_firstHomology_of_not_hasLocalArguments
    (h : ¬HasLocalArguments X) : Uncountable (SingularHomology ℤ X 1) := by
  have := uncountable_binary
  obtain ⟨u, hu⟩ := exists_injective_firstHomology_of_not_hasLocalArguments h
  exact (hu 1 one_ne_zero).uncountable

/-- Rationalisation preserves the lower bound on the size of first homology. -/
theorem uncountable_rat_firstHomology_of_not_hasLocalArguments
    (h : ¬HasLocalArguments X) : Uncountable (SingularHomology ℚ X 1) := by
  have := uncountable_binary
  obtain ⟨u, hu⟩ := exists_injective_firstHomology_of_not_hasLocalArguments h
  obtain ⟨v, hv⟩ := exists_injection_rationalHomology_of_nsmul (n := 0) u hu
  exact hv.uncountable

/-- Finite generation of integral homology suffices for common arguments. -/
theorem hasLocalArguments_of_fg_homology (h : FinitelyGeneratedHomologySpace X) :
    HasLocalArguments X := by
  by_contra hn
  have := h.fg 1
  exact (uncountable_firstHomology_of_not_hasLocalArguments hn).not_countable
    (Countable.of_moduleFinite (R := ℤ))

/-- Finite dimensionality of rational first homology suffices for common arguments. -/
theorem hasLocalArguments_of_finite_rat_firstHomology
    [Module.Finite ℚ (SingularHomology ℚ X 1)] : HasLocalArguments X := by
  by_contra hn
  exact (uncountable_rat_firstHomology_of_not_hasLocalArguments hn).not_countable
    (Countable.of_moduleFinite (R := ℚ))

/-- Vanishing Euler characteristic, including the finiteness requirement
in its definition, gives common argument neighbourhoods. -/
theorem hasLocalArguments_of_euler_zero (h : EulerCharacteristicZeroSpace X) :
    HasLocalArguments X := by
  obtain ⟨_, -, hf, -⟩ := h.out
  have := hf 1
  exact hasLocalArguments_of_finite_rat_firstHomology

end TopologyByExample
