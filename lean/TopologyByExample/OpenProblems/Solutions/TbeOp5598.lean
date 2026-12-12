/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.OpenExtension

/-!
# Homeomorphisms in the either-or topology

All points of the either-or space are isolated except the distinguished point of its open
extension. A neighbourhood of that point contains the entire open extension and can omit at
most the two points of the other summand. Thus in every compact-open test the compact source
is finite or the open target is cofinite.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5598

/-- The either-or space has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchEitherOrHasCompactOpenHomeoGroup := by
  let A := WithDiscreteTopology ℝ
  let p : OpenExtension A ⊕ Bool := Sum.inl OpenExtension.point
  have iso : ∀ x ≠ p, IsOpen ({x} : Set (OpenExtension A ⊕ Bool)) := by
    rintro (a|b) hne
    · cases a with
      | point => exact (hne rfl).elim
      | coe a =>
        have hopen : IsOpen ({(a : OpenExtension A)} : Set (OpenExtension A)) := by
          simpa using OpenExtension.isOpen_image_some (X := A) (isOpen_discrete ({a} : Set A))
        simpa using (isOpenMap_inl (Y := Bool) _ hopen)
    · simpa using (isOpenMap_inr (X := OpenExtension A) _ (isOpen_discrete ({b} : Set Bool)))
  apply CompactOpenPermutations.of_scattered
  intro K U hK hU sub
  by_cases hp : p ∈ U
  · right
    have heq : Sum.inl ⁻¹' U = (univ : Set (OpenExtension A)) :=
      OpenExtension.eq_univ_of_isOpen_of_point_mem (hU.preimage continuous_inl) hp
    refine (finite_range (Sum.inr (α := OpenExtension A) (β := Bool))).subset ?_
    rintro (a|b) h
    · exact (h (show a ∈ Sum.inl ⁻¹' U by rw [heq]; exact mem_univ _)).elim
    · exact mem_range_self b
  · exact Or.inl (CompactOpenPermutations.finite_of_isolated hK
      (fun x hx ↦ iso x (fun he ↦ hp (he ▸ sub hx))))

end TopologyByExample.OpenProblems.Solutions.TbeOp5598
