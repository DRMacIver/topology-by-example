/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# General facts about `k`-bounded sober spaces

Auxiliary lemmas for problem TBE-OP-4380, stated with the catalogue's definitions
`SpmAndArxivSurveys.SpecLe`, `SpmAndArxivSurveys.IsKBoundedSober` and
`SpmAndArxivSurveys.PreservesIrreducibleSup`.

* `specLe_map`: continuous maps are monotone for the specialization order.
* `upperBound_closure_iff`: a set and its closure have the same upper bounds in the
  specialization order (part (4) of Proposition 2.1 in Lu–Wang–Wu–Zhao).
* `mem_closure_of_isSup`: in a `k`-bounded sober space, the supremum of a nonempty
  preirreducible set (closed or not) lies in its closure.
* `preservesIrreducibleSup_of_continuous`: every continuous map out of a `k`-bounded sober space
  preserves existing suprema of irreducible closed sets, since such a supremum is the largest
  element of the set. This is the special case of Propositions 2.4 and 2.6 of Lu–Wang–Wu–Zhao
  (taken there from Zhao–Ho) that the proof of their Proposition 3.8 uses; the short proof here is
  our own and does not pass through the irreducibly derived topology.

Reference (read directly): J. Lu, K. Wang, G. Wu, B. Zhao, *Nonexistence of k-bounded
sobrification*, arXiv:2011.11606 (preprint), Sections 2 and 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4380

open SpmAndArxivSurveys

universe u

section General

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous maps are monotone for the specialization order. -/
theorem specLe_map {f : X → Y} (hf : Continuous f) {x y : X} (h : SpecLe x y) :
    SpecLe (f x) (f y) := by
  have := image_closure_subset_closure_image hf ⟨x, h, rfl⟩
  simpa [image_singleton] using this

/-- Every point lies below itself in the specialization order. -/
theorem specLe_refl (x : X) : SpecLe x x := subset_closure (mem_singleton x)

/-- Open sets are upper sets for the specialization order. -/
theorem specLe_mem_of_isOpen {U : Set X} (hU : IsOpen U) {x y : X} (h : SpecLe x y)
    (hx : x ∈ U) : y ∈ U := by
  obtain ⟨z, hzU, hz⟩ := mem_closure_iff.mp h U hU hx
  rw [mem_singleton_iff.mp hz] at hzU
  exact hzU

/-- A set and its closure have the same upper bounds in the specialization order. -/
theorem upperBound_closure_iff {S : Set X} {y : X} :
    (∀ x ∈ closure S, SpecLe x y) ↔ ∀ x ∈ S, SpecLe x y :=
  ⟨fun h x hx => h x (subset_closure hx), fun h => closure_minimal h isClosed_closure⟩

/-- An upper bound of `f '' S` is an upper bound of `f '' closure S`, for continuous `f`. -/
theorem upperBound_image_closure {f : X → Y} (hf : Continuous f) {S : Set X} {w : Y}
    (h : ∀ x ∈ S, SpecLe (f x) w) : ∀ y ∈ f '' closure S, SpecLe y w := by
  intro y hy
  refine upperBound_closure_iff.2 ?_ y (image_closure_subset_closure_image hf hy)
  rintro _ ⟨x, hx, rfl⟩
  exact h x hx

/-- In a `k`-bounded sober space the supremum (in the specialization order) of a nonempty
preirreducible set lies in the closure of the set. -/
theorem mem_closure_of_isSup (hX : IsKBoundedSober X) {S : Set X} (hne : S.Nonempty)
    (hirr : IsPreirreducible S) {s : X} (hub : ∀ x ∈ S, SpecLe x s)
    (hlub : ∀ y, (∀ x ∈ S, SpecLe x y) → SpecLe s y) : s ∈ closure S := by
  obtain ⟨x, hx, -⟩ := hX.2 (closure S) hne.closure isClosed_closure hirr.closure
    ⟨s, upperBound_closure_iff.2 hub, fun y hy => hlub y (upperBound_closure_iff.1 hy)⟩
  have : SpecLe s x := hlub x fun z hz => by
    change z ∈ closure {x}
    rw [← hx]
    exact subset_closure hz
  rw [hx]
  exact this

/-- Every continuous map out of a `k`-bounded sober space preserves existing suprema of
nonempty irreducible closed sets: such a supremum belongs to the set, so it is its largest
element, and monotone maps preserve largest elements. -/
theorem preservesIrreducibleSup_of_continuous (hX : IsKBoundedSober X) {f : X → Y}
    (hf : Continuous f) : PreservesIrreducibleSup f := by
  refine ⟨hf, fun F s hne hcl hirr hub hlub => ?_⟩
  have hs : s ∈ F := by
    simpa [hcl.closure_eq] using mem_closure_of_isSup hX hne hirr hub hlub
  refine ⟨?_, fun w hw => hw (f s) (mem_image_of_mem f hs)⟩
  rintro _ ⟨x, hx, rfl⟩
  exact specLe_map hf (hub x hx)

end General

end TopologyByExample.OpenProblems.Solutions.TbeOp4380
