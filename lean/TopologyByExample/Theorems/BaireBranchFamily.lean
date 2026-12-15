/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Logic.Encodable.Pi
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The almost disjoint family of branches of `ℕ^{<ω}`

Code the finite sequences of natural numbers by natural numbers. Each `x : ℕ → ℕ` gives the set
`branch x` of codes of its finite prefixes. These sets are infinite, and two distinct branches
share only finitely many prefixes, so they form an almost disjoint family on `ℕ` indexed by the
Baire space `ℕ → ℕ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BaireBranches

open Set

/-- Code of a finite prefix, including its length. -/
def prefixCode (x : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (⟨n, fun i ↦ x i⟩ : Σ n : ℕ, Fin n → ℕ)

/-- A member of the almost disjoint family of all branches through the tree of
finite sequences of natural numbers. -/
def branch (x : ℕ → ℕ) : Set ℕ := range (prefixCode x)

/-- The prefix codes along one branch have distinct lengths. -/
theorem branch_infinite (x : ℕ → ℕ) : (branch x).Infinite := by
  refine infinite_range_of_injective (fun n m h ↦ ?_)
  exact congrArg Sigma.fst (Encodable.encode_injective h)

/-- The first differing digit bounds the lengths of common prefixes. -/
theorem branch_ad {x y : ℕ → ℕ} (hne : x ≠ y) : (branch x ∩ branch y).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ((finite_Iic i).image (prefixCode x)).subset ?_
  rintro k ⟨⟨n, rfl⟩, m, hm⟩
  have he : (⟨m, fun j ↦ y j⟩ : Σ n : ℕ, Fin n → ℕ) = ⟨n, fun j ↦ x j⟩ :=
    Encodable.encode_injective hm
  obtain ⟨rfl, hv⟩ := Sigma.mk.inj he
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun h ↦ hi ?_), rfl⟩
  exact (congrFun (eq_of_heq hv) ⟨i, h⟩).symm

end TopologyByExample.BaireBranches
