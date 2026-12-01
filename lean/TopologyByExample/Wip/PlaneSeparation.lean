/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Separation.Regular

/-!
# Preparatory separation lemmas for the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.PlaneSeparation

/-- Urysohn separation can be chosen binary on a compact totally disconnected set. -/
theorem exists_continuous_binary_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ f : C(X, ℝ), EqOn f 0 A ∧ EqOn f 1 B ∧
      (∀ x ∈ K, f x = 0 ∨ f x = 1) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr ht
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open
    (hA.preimage (continuous_subtypeVal : Continuous ((↑) : K → X)))
    ((hB.preimage (continuous_subtypeVal : Continuous ((↑) : K → X))).isOpen_compl)
    (by
      intro x hxA hxB
      exact Set.disjoint_left.mp hd hxA hxB)
  have hC0 : IsClosed (((↑) : K → X) '' C) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.isClosed
  have hC1 : IsClosed (((↑) : K → X) '' Cᶜ) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.compl.isClosed
  have hdisj : Disjoint (A ∪ ((↑) : K → X) '' C)
      (B ∪ ((↑) : K → X) '' Cᶜ) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    rcases hx with hxA | ⟨y, hyC, rfl⟩
    · rcases hy with hxB | ⟨y, hyC, rfl⟩
      · exact Set.disjoint_left.mp hd hxA hxB
      · exact hyC (hAC hxA)
    · rcases hy with hyB | ⟨z, hzC, he⟩
      · exact hCB hyC hyB
      · have he' : z = y := Subtype.ext he
        exact hzC (he' ▸ hyC)
  obtain ⟨f, hfA, hfB, hf⟩ := exists_continuous_zero_one_of_isClosed
    (hA.union hC0) (hB.union hC1) hdisj
  refine ⟨f, fun x hx ↦ hfA (Or.inl hx), fun x hx ↦ hfB (Or.inl hx), ?_, hf⟩
  intro x hx
  by_cases hxc : (⟨x, hx⟩ : K) ∈ C
  · exact Or.inl (hfA (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))
  · exact Or.inr (hfB (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))

/-- Two closed sets can be separated by signs without a zero on a compact
 totally disconnected set. -/
theorem exists_continuous_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ g : C(X, ℝ), EqOn g (fun _ ↦ -1) A ∧ EqOn g 1 B ∧
      ∀ x ∈ K, g x ≠ 0 := by
  obtain ⟨f, hfA, hfB, hfK, _⟩ := exists_continuous_binary_on_compact hK ht hA hB hd
  let g : C(X, ℝ) := ⟨fun x ↦ 2 * f x - 1, by fun_prop⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro x hx
    change 2 * f x - 1 = -1
    rw [hfA hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 = 1
    rw [hfB hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 ≠ 0
    rcases hfK x hx with h | h <;> rw [h] <;> norm_num

end TopologyByExample.PlaneSeparation
