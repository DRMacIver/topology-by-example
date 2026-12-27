/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteSupports

/-!
# Disjoint closed sets defined by repeated values

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I : Type}

/-- Functions for which only the default value can occur at two positions. -/
def repeats (k : ℕ) : Set (I → ℕ) := {x | ∀ i j, x i ≠ k → x i = x j → i = j}

theorem closed_repeats (k : ℕ) : IsClosed (repeats (I := I) k) := by
  have h (i j : I) : IsClosed {x : I → ℕ | x i ≠ k → x i = x j → i = j} :=
    (isClosed_discrete {a : ℕ × ℕ | a.1 ≠ k → a.1 = a.2 → i = j}).preimage
      (show Continuous (fun x : I → ℕ ↦ (x i, x j)) from
        (continuous_apply i).prodMk (continuous_apply j))
  simpa only [repeats, ofPred_forall] using isClosed_iInter fun i ↦ isClosed_iInter (h i)

/-- Distinct defaults are incompatible on an uncountable set. -/
theorem disjoint_repeats [Uncountable I] : repeats (I := I) 0 ⊆ (repeats 1)ᶜ := by
  intro x hx hx'
  have hi : Injective x := by
    intro i j h
    by_cases h0 : x i = 0
    · exact hx' i j (h0 ▸ zero_ne_one) h
    exact hx i j h0 h
  exact not_countable (α := I) hi.countable

/-- The two closed sets have intersecting projections to every
countable set of coordinates. -/
theorem projections {S : Set I} (hs : S.Countable) :
    ∃ x ∈ repeats 0, ∃ y ∈ repeats 1, EqOn x y S := by
  classical
  have := hs.to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat S
  let u (k : ℕ) (i : I) := if h : i ∈ S then f ⟨i, h⟩ else k
  have hu (k : ℕ) : u k ∈ repeats k := by
    intro i j he h
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · exact congrArg Subtype.val (hf (show f ⟨i, hi⟩ = f ⟨j, hj⟩ from by
          simpa only [u, dite_eq_left hi, dite_eq_left hj] using h))
      exact (he (h.trans (dite_eq_right hj))).elim
    exact (he (dite_eq_right hi)).elim
  exact ⟨_, hu 0, _, hu 1, fun i hi ↦ by simp only [u, dite_eq_left hi]⟩

/-- Stone's nonnormality obstruction, using countable traces of cylinders. -/
theorem not_normal_separable [Uncountable I] [SeparableSpace (I → ℕ)] :
    ¬NormalSpace (I → ℕ) := by
  intro h
  obtain ⟨U, ho, hx, hy⟩ := normal_exists_closure_subset
    (closed_repeats 0) (closed_repeats 1).isOpen_compl (disjoint_repeats (I := I))
  obtain ⟨S, hs, hf⟩ := support ho
  obtain ⟨x, h₀, y, h₁, he⟩ := projections hs
  exact hy (hf x (hx h₀) y he) h₁

end TopologyByExample.WideDiscrete
