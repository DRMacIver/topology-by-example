/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ScottChains
public import TopologyByExample.Spaces.ChenDcpo

/-!
# An obstruction from the ground layer of Chen's dcpo

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set
namespace TopologyByExample.ChenDcpo

open Chen

/-- Cut out an inclusion chain using full and empty masks on the unrestricted ground layer. -/
theorem not_countableDimensional : ¬ CountableDimensionalSpace ChenDcpo := by
  classical
  obtain ⟨c, hc, hm⟩ := real_cuts_nat
  let A : ℝ → Mask := fun x j ↦ if j ∈ c x then ∅ else Finset.univ
  refine not_countableDimensional_of_spec_chain (fun x ↦ ground (A x)) ?_ ?_
  · intro x y h
    apply hc
    ext j
    have he : A x j = A y j := congrArg (fun p : ChenDcpo ↦ p.val.A j) h
    have hs : 0 < size j := by
      cases j with
      | zero => decide
      | succ i => rw [size]; positivity
    let z : Letter j := ⟨0, hs⟩
    have hz : z ∈ A x j ↔ z ∈ A y j := by rw [he]
    by_cases hx : j ∈ c x <;> by_cases hy : j ∈ c y <;> simp [A, hx, hy] at hz ⊢
  · intro x y h
    refine spec_iff.mpr ⟨le_rfl, fun j ↦ ?_⟩
    change A y j ⊆ A x j
    by_cases hx : j ∈ c x
    · simp [A, hx, hm h hx]
    simp [A, hx]

end TopologyByExample.ChenDcpo
