/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BasisBlock
import Mathlib.Topology.Algebra.Monoid

/-!
# Binary moments on finite subspaces

Test a binary function on an initial segment of the basis by summing it
against square-free monomials. Eventual vanishing must hold uniformly over
the monomials of each bounded degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- A square-free monomial with the prescribed set of variables. -/
def mono (s : Finset ℕ) (v : V) : Scalar := ∏ i ∈ s, v i

theorem mono_insert {s : Finset ℕ} {i : ℕ} (h : i ∉ s) (x : V) :
    mono (insert i s) x = x i * mono s x := Finset.prod_insert h

theorem mono_eq (s : Finset ℕ) (x : V) :
    mono s x = if s ⊆ x.support then 1 else 0 := by
  induction s using Finset.induction_on with
  | empty => simp [mono]
  | @insert i s h ih =>
    simp only [mono_insert h, ih, Finset.insert_subset_iff, Finsupp.mem_support_iff]
    rcases bit_cases (x i) with he | he <;> simp [he]

/-- The sum of a function against a monomial over the sample subspace. -/
def sumOn (U : Window) (s : Finset ℕ) : Full →+ Scalar where
  toFun f := ∑ x ∈ U.property.toFinset, f x * mono s x
  map_zero' := by simp
  map_add' := by
    intro f g
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]

theorem sumOn_apply (U : Window) (s : Finset ℕ) (f : Full) :
    sumOn U s f = ∑ x ∈ U.property.toFinset, f x * mono s x := rfl

theorem sumOn_continuous (U : Window) (s : Finset ℕ) : Continuous (sumOn U s) := by
  simp only [show (sumOn U s : Full → Scalar) =
    fun f ↦ ∑ x ∈ U.property.toFinset, f x * mono s x from rfl]
  apply continuous_finsetSum
  intro x _
  exact (show Continuous (fun t : Scalar ↦ t * mono s x) from
    continuous_of_discreteTopology).comp (continuous_apply x)

/-- The moment for an initial segment of the basis. -/
abbrev atStage (n : ℕ) (s : Finset ℕ) := sumOn (initial n) s

/-- All moments through degree k vanish at the given stage. -/
def Vanish (f : Full) (k n : ℕ) : Prop :=
  ∀ s : Finset ℕ, s.card ≤ k → atStage n s f = 0

/-- The full moment space. -/
def full : Submodule Scalar Full where
  carrier := {f | ∀ k, ∃ N, ∀ n ≥ N, Vanish f k n}
  zero_mem' := fun _ ↦ ⟨0, fun n _ s _ ↦ map_zero (atStage n s)⟩
  add_mem' := by
    intro f g hf hg k
    obtain ⟨m, hm⟩ := hf k
    obtain ⟨l, hl⟩ := hg k
    refine ⟨max m l, fun n hn s hs ↦ ?_⟩
    rw [map_add, hm n (le_trans (le_max_left _ _) hn) s hs,
      hl n (le_trans (le_max_right _ _) hn) s hs, zero_add]
  smul_mem' := by
    intro c f hf
    rcases bit_cases c with rfl | rfl
    · rw [zero_smul]
      exact fun _ ↦ ⟨0, fun n _ s _ ↦ map_zero (atStage n s)⟩
    · rwa [one_smul]

theorem mem_full {f : Full} : f ∈ full ↔ ∀ k, ∃ N, ∀ n ≥ N, Vanish f k n := Iff.rfl

/-- The moment space restricted to nonzero vectors. -/
def space : Submodule Scalar Bits := full.map restriction

end Moment

end TopologyByExample.ConnectedCuts.Boolean
