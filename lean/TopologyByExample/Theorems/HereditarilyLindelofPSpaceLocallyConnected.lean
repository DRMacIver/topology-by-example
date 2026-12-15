/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Hereditarily Lindelöf P-spaces are locally connected

Let `U` be an open neighbourhood of `x` in a hereditarily Lindelöf P-space, and let `R` be the
union of all open sets `B ⊆ U` with `U \ B` open and `x ∉ B`. Since `R` is Lindelöf, countably many
such sets `B` already cover `R`, so `C = U \ R` is a countable intersection of open sets, hence
open. If `C` were split by two open sets with `x` in the first, the part of `C` in the second would
be one of the sets `B` above, so it would lie in `R` and hence be empty. Thus `C` is a connected
open neighbourhood of `x` inside `U`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A hereditarily Lindelöf P-space is locally connected. -/
theorem locallyConnectedSpace_of_hereditarilyLindelof_pSpace [HereditarilyLindelofSpace X]
    [PSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  let F : Set (Set X) := {B | IsOpen B ∧ B ⊆ U ∧ IsOpen (U \ B) ∧ x ∉ B}
  let R := ⋃₀ F
  have hRo : IsOpen R := isOpen_sUnion fun B hB ↦ hB.1
  obtain ⟨r, hrc, hr⟩ := (HereditarilyLindelofSpace.isLindelof R).elim_countable_subcover
    (fun B : F ↦ (B : Set X)) (fun B ↦ B.property.1) (by
      rintro y ⟨B, hB, hyB⟩
      exact mem_iUnion.2 ⟨⟨B, hB⟩, hyB⟩)
  have hC : U \ R = U ∩ ⋂ B : r, (U \ (B.val : Set X)) := by
    ext y
    constructor
    · rintro ⟨hyU, hyR⟩
      exact ⟨hyU, mem_iInter.2 fun B ↦ ⟨hyU, fun hyB ↦ hyR ⟨B.val, B.val.property, hyB⟩⟩⟩
    · rintro ⟨hyU, hy⟩
      refine ⟨hyU, fun hyR ↦ ?_⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hr hyR)
      exact (mem_iInter.1 hy ⟨i, hi⟩).2 hyi
  have := hrc.to_subtype
  have hCo : IsOpen (U \ R) := by
    rw [hC]
    exact hUo.inter (PSpace.isOpen_iInter _ fun B ↦ B.val.property.2.2.1)
  have hxC : x ∈ U \ R := ⟨hxU, fun ⟨_, hB, hxB⟩ ↦ hB.2.2.2 hxB⟩
  have key : ∀ P Q : Set X, IsOpen P → IsOpen Q → U \ R ⊆ P ∪ Q → x ∈ P →
      (U \ R) ∩ (P ∩ Q) = ∅ → (U \ R) ∩ Q = ∅ := by
    intro P Q hP hQ hPQ hxP hPQe
    have hdiff : U \ ((U \ R) ∩ Q) = (U ∩ R) ∪ ((U \ R) ∩ P) := by
      ext y
      constructor
      · rintro ⟨hyU, hy⟩
        by_cases hyR : y ∈ R
        · exact Or.inl ⟨hyU, hyR⟩
        · refine Or.inr ⟨⟨hyU, hyR⟩, ?_⟩
          rcases hPQ ⟨hyU, hyR⟩ with h | h
          · exact h
          · exact (hy ⟨⟨hyU, hyR⟩, h⟩).elim
      · rintro (⟨hyU, hyR⟩ | ⟨hyC, hyP⟩)
        · exact ⟨hyU, fun h ↦ h.1.2 hyR⟩
        · refine ⟨hyC.1, fun h ↦ ?_⟩
          have hy : y ∈ (U \ R) ∩ (P ∩ Q) := ⟨hyC, hyP, h.2⟩
          rw [hPQe] at hy
          exact hy
    have hBF : (U \ R) ∩ Q ∈ F := by
      refine ⟨hCo.inter hQ, fun y hy ↦ hy.1.1, ?_, fun hx ↦ ?_⟩
      · rw [hdiff]
        exact (hUo.inter hRo).union (hCo.inter hP)
      · have hx' : x ∈ (U \ R) ∩ (P ∩ Q) := ⟨hxC, hxP, hx.2⟩
        rw [hPQe] at hx'
        exact hx'
    exact eq_empty_iff_forall_notMem.2 fun y hy ↦ hy.1.2 ⟨_, hBF, hy⟩
  refine ⟨U \ R, sdiff_subset.trans hUN, hCo, hxC, ⟨x, hxC⟩, ?_⟩
  intro P Q hP hQ hPQ ⟨y, hyC, hyP⟩ ⟨z, hzC, hzQ⟩
  rw [← ne_empty_iff_nonempty]
  intro hPQe
  rcases hPQ hxC with hxP | hxQ
  · have h := key P Q hP hQ hPQ hxP hPQe
    exact (eq_empty_iff_forall_notMem.1 h) z ⟨hzC, hzQ⟩
  · have h := key Q P hQ hP (by rwa [union_comm]) hxQ (by rwa [inter_comm Q P])
    exact (eq_empty_iff_forall_notMem.1 h) y ⟨hyC, hyP⟩

end TopologyByExample
