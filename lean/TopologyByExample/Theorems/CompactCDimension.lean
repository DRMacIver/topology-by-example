/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A dimension bound for compact C-spaces

Finitely many principal upper sets cover the space. An open cover
therefore has a subcover of uniformly bounded size, by choosing one
member through each of the finitely many generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Compact C-spaces have finite covering dimension. -/
theorem CSpace.finiteDimensional {X : Type*} [TopologicalSpace X] [CSpace X] [CompactSpace X] :
    FiniteDimensionalSpace X := by
  classical
  let W (y : X) := interior (saturation {y})
  have cover : univ ⊆ ⋃ y, W y := by
    intro x _
    obtain ⟨y, -, hx⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
    exact mem_iUnion.mpr ⟨y, hx⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W (fun _ ↦ isOpen_interior) cover
  refine ⟨s.card, fun m U ho hc ↦ ?_⟩
  choose i hi using iUnion_eq_univ_iff.mp hc
  let I := s.image i
  let V (k) := if k ∈ I then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases h : k ∈ I <;> simp [V, h, ho k]
  · by_cases h : k ∈ I <;> simp [V, h]
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    refine mem_iUnion.mpr ⟨i y, ?_⟩
    have hI : i y ∈ I := Finset.mem_image_of_mem _ hy
    rw [show V (i y) = U (i y) from ite_eq_left hI]
    exact mem_sInter.mp (interior_subset hxy) _ ⟨ho _, singleton_subset_iff.mpr (hi y)⟩
  have hsub : {k | x ∈ V k} ⊆ (I : Set (Fin m)) := by
    intro k hx
    by_contra hk
    simp [V, show k ∉ I from hk] at hx
  have hcard : I.card ≤ s.card := Finset.card_image_le
  exact (ncard_le_ncard hsub).trans (by simpa using hcard.trans (Nat.le_succ s.card))

end TopologyByExample
