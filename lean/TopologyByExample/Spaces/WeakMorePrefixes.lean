/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Two prefix properties of an uncountable family of binary sequences

Arbitrary finite prefixes repeat, but within any countable subfamily
each label has a prefix separating it from all earlier labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace Row

variable {D : Type} (f : D ↪ (ℕ → Bool))

/-- Agreement of the first `n` bits. -/
def agree (i j : D) (n : ℕ) : Prop := ∀ k < n, f i k = f j k

theorem repeated_prefix [Uncountable D] (N : D → ℕ) :
    ∃ i j, i ≠ j ∧ N i = N j ∧ agree f i j (N i) := by
  let p (d : D) : Σ n : ℕ, Fin n → Bool := ⟨N d, fun k ↦ f d k.val⟩
  have hn : ¬ Function.Injective p := fun hi ↦ not_countable hi.countable
  unfold Function.Injective at hn
  push Not at hn
  obtain ⟨i, j, he, hij⟩ := hn
  have h : N i = N j := congrArg Sigma.fst he
  refine ⟨i, j, hij, h, fun k hk ↦ ?_⟩
  let entry (q : Σ n : ℕ, Fin n → Bool) := if h : k < q.1 then q.2 ⟨k, h⟩ else false
  have hj := hk.trans_eq h
  simpa [p, entry, hk, hj] using congrArg entry he

theorem separating_prefix {S : Set D} (r : S ↪ ℕ) (i : S) :
    ∃ n, ∀ j : S, r j < r i → ∀ m, agree f i.val j.val m → m ≤ n := by
  have h (j : S) : ∃ k, r j < r i → f i.val k ≠ f j.val k := by
    by_cases hij : r j < r i
    · have hn : f i.val ≠ f j.val :=
        fun he ↦ hij.ne (congrArg r (Subtype.ext (f.injective he))).symm
      obtain ⟨k, hk⟩ := Function.ne_iff.mp hn
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun h ↦ (hij h).elim⟩
  choose k hk using h
  obtain ⟨n, hn⟩ := (((finite_Iio (r i)).preimage r.injective.injOn).image k).bddAbove
  refine ⟨n, fun j hj m he ↦ le_of_not_gt fun hmn ↦ ?_⟩
  exact hk j hj (he _ ((hn (mem_image_of_mem k hj)).trans_lt hmn))

theorem prefix_bounds {S : Set D} (hs : S.Countable) :
    ∃ N : D → ℕ, ∀ i ∈ S, ∀ j ∈ S, i ≠ j →
      ∀ n, agree f i j n → n ≤ N i ∨ n ≤ N j := by
  classical
  have := hs.to_subtype
  obtain ⟨r⟩ : Nonempty (S ↪ ℕ) := ⟨⟨_, (exists_injective_nat S).choose_spec⟩⟩
  choose N hn using separating_prefix f r
  refine ⟨fun i ↦ if h : i ∈ S then N ⟨i, h⟩ else 0, fun i hi j hj hij n he ↦ ?_⟩
  simp only [dite_eq_left hi, dite_eq_left hj]
  have hne : r ⟨i, hi⟩ ≠ r ⟨j, hj⟩ := fun h ↦ hij (congrArg Subtype.val (r.injective h))
  rcases hne.lt_or_gt with h | h
  · exact Or.inr (hn _ _ h n fun k hk ↦ (he k hk).symm)
  exact Or.inl (hn _ _ h n he)

end Row

end TopologyByExample.WeakProduct.Switch
