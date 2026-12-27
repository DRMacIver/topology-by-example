/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanOnePoint
public import TopologyByExample.Spaces.TransversalFanStandard

/-!
# At most ℵ₁ isolated points

A first countable T₁ space with countable pair incidence admits a
point-countable basis provided it has at most ℵ₁ isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set Cardinal TopologicalSpace Thinning

variable {X : Type} [TopologicalSpace X] [T1Space X] [FirstCountableTopology X]

theorem CountablePairs.pointCountable {B : Set (Set X)} (h : CountablePairs B)
    (hb : IsTopologicalBasis B) (hc : #{x : X | IsOpen ({x} : Set X)} ≤ ℵ₁) :
    ∃ C : Set (Set X), IsTopologicalBasis C ∧ ∀ x, {V ∈ C | x ∈ V}.Countable := by
  let S := {x : X | IsOpen ({x} : Set X)}
  obtain ⟨e⟩ : Nonempty (S ↪ First) := hc.trans_eq first_size.symm
  choose D hd hs hm using fun U ↦ remove_first e U
  let f (U : Set X) := U \ D U
  let C := f '' B ∪ singleton '' S
  refine ⟨C, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun x ↦ ?_⟩
  · rintro _ (⟨U, hu, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact (hb.isOpen hu).sdiff (hd U).finite.isClosed
    exact hx
  · intro x U hx ho
    by_cases hi : x ∈ S
    · exact ⟨_, Or.inr (mem_image_of_mem _ hi), rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hxv, ht⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨f V, Or.inl (mem_image_of_mem _ hv), ⟨hxv, fun h' ↦ hi (hs V h')⟩,
      sdiff_subset.trans ht⟩
  have count : {U ∈ B | x ∈ f U}.Countable := by
    by_cases hi : x ∈ S
    · let i : S := ⟨x, hi⟩
      have hj := (countable_initial (e i)).preimage e.injective
      have hp (j) (hj' : j ∈ e ⁻¹' Iio (e i)) :
          {U ∈ B | j.val ∈ U ∧ x ∈ U}.Countable :=
        h j.val x fun he ↦ (ne_of_lt (show e j < e i from hj'))
          (congrArg e (Subtype.ext he))
      refine (hj.biUnion hp).mono ?_
      intro U hu
      obtain ⟨j, hji, hjU⟩ := hm U i hu.2
      exact mem_iUnion₂.mpr ⟨j, hji, hu.1, hjU, hu.2.1⟩
    refine Set.Countable.mono ?_ (h.nonisolated (x := x) hb hi)
    exact fun _ hu ↦ ⟨hu.1, hu.2.1⟩
  refine ((count.image f).insert {x}).mono ?_
  rintro _ ⟨⟨U, hu, rfl⟩ | ⟨y, _, rfl⟩, hx⟩
  · exact Or.inr (mem_image_of_mem f ⟨hu, hx⟩)
  exact Or.inl (congrArg singleton (mem_singleton_iff.mp hx).symm)

namespace Data

theorem Thin.many_isolated {K : Type} {M : Data K} (h : M.Thin) (hn : ¬M.PointCountable) :
    ℵ₁ < #{p : M.Space | IsOpen ({p} : Set M.Space)} :=
  lt_of_not_ge fun hc ↦ hn (h.basis.pointCountable M.isBasis hc)

end Data

end TopologyByExample.TransversalFans
