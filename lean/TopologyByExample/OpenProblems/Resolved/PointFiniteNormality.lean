/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PointFinitePartitions

/-!
# The two point-finite cover conditions

A partition of unity subordinate to a point-finite cover gives a
locally finite open refinement. Applying the partition property to
two-set covers also gives normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.QagtPartQ2.HasPointFinitePartitions

variable {X : Type*} [TopologicalSpace X]

/-- The partition requirement implies the catalogue condition. -/
theorem isPfNormal (h : HasPointFinitePartitions X) : IsPfNormal X := by
  refine ⟨h.1, fun 𝒰 ho hc hf ↦ ?_⟩
  obtain ⟨ρ, hρ⟩ := h.2 𝒰 ho hc hf
  refine ⟨𝒰, fun i ↦ support (ρ i), ρ.locallyFinite, fun i ↦
    ⟨(ρ i).continuous.isOpen_support, i.val, i.property,
      (subset_tsupport _).trans (hρ i)⟩, iUnion_eq_univ_iff.mpr ?_⟩
  intro x
  obtain ⟨i, hi⟩ := ρ.exists_pos (mem_univ x)
  exact ⟨i, hi.ne'⟩

/-- The partition requirement implies normality, even using only
covers consisting of two open sets. -/
theorem normalSpace (h : HasPointFinitePartitions X) : NormalSpace X := by
  constructor
  intro A B hA hB hd
  let 𝒰 : Set (Set X) := {Aᶜ, Bᶜ}
  have ho : ∀ U ∈ 𝒰, IsOpen U := by
    intro U hU
    rcases mem_insert_iff.mp hU with rfl | he
    · exact hA.isOpen_compl
    · rw [mem_singleton_iff.mp he]
      exact hB.isOpen_compl
  have hc : ⋃₀ 𝒰 = univ := by
    rw [sUnion_insert, sUnion_singleton, ← compl_inter, disjoint_iff_inter_eq_empty.mp hd,
      compl_empty]
  have hfin : 𝒰.Finite := (finite_singleton _).insert _
  obtain ⟨ρ, hρ⟩ := h.2 𝒰 ho hc fun x ↦ hfin.subset (fun _ hx ↦ hx.1)
  let j : 𝒰 := ⟨Bᶜ, by simp [𝒰]⟩
  refine ⟨support (ρ j), (tsupport (ρ j))ᶜ, (ρ j).continuous.isOpen_support,
    isClosed_closure.isOpen_compl, ?_, fun x hx hmem ↦ hρ j hmem hx,
    disjoint_left.mpr (fun _ hx hn ↦ hn (subset_tsupport _ hx))⟩
  intro x hx
  obtain ⟨i, hi⟩ := ρ.exists_pos (mem_univ x)
  have hxi : x ∈ i.val := hρ i (subset_tsupport _ hi.ne')
  rcases mem_insert_iff.mp i.property with he | he
  · rw [he] at hxi
    exact (hxi hx).elim
  · have hij : i = j := Subtype.ext (mem_singleton_iff.mp he)
    exact hij ▸ (show x ∈ support (ρ i) from hi.ne')

end TopologyByExample.OpenProblems.QagtPartQ2.HasPointFinitePartitions
