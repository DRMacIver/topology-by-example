/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Finite boxes of weak base indices

If only finitely many indices lie below any pointwise bound in a
countable product of copies of ℕ, there are only countably many
indices in total. This applies to the isolated points in a relatively
compact set when the nonisolated points are countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {I X : Type*}

/-- In a countable power of ℕ every convergent sequence lies under a
single pointwise bound. Thus finite preimages of boxes enforce countability. -/
theorem countable_of_finite_bounds [Countable I] (f : X → I → ℕ)
    (hf : ∀ g, {x | f x ≤ g}.Finite) : Countable X := by
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro g hg
    have hn : g ∉ closure (range f \ {g}) := by
      intro hc
      obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hc
      choose b hb using fun i ↦
        (ht.isCompact_insert_range.image (continuous_apply i)).bddAbove
      have hr : (range s).Finite := by
        apply ((hf b).image f).subset
        rintro _ ⟨n, rfl⟩
        obtain ⟨x, he⟩ := (hs n).1
        refine ⟨x, ?_, he⟩
        change f x ≤ b
        rw [he]
        exact fun i ↦ hb i (mem_image_of_mem _ (mem_insert_of_mem _ (mem_range_self n)))
      obtain ⟨n, he⟩ := hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦
        mem_range_self n)
      exact (hs n).2 he
    exact ⟨_, isClosed_closure.isOpen_compl, subset_antisymm (fun _ h ↦
      by_contra fun he ↦ h.1 (subset_closure ⟨h.2, he⟩))
      (singleton_subset_iff.mpr ⟨hn, hg⟩)⟩
  have hc := (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd
  exact countable_univ_iff.mp ((hc.biUnion fun g _ ↦ (hf g).countable).mono
    fun x _ ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self x, show f x ≤ f x from le_rfl⟩)

variable [TopologicalSpace X] [Weak X] [T1Space X]

/-- Index isolated points by the depth needed to exclude them from
the weak bases at the nonisolated points. Every pointwise bounded
set of indices describes a relatively closed discrete set in U. -/
theorem isolated_bounds {S U : Set X} (hs : IsClosed S) (hu : IsOpen U) :
    ∃ f : ((S ∩ U) \ cbDerivedSet S : Set X) → (cbDerivedSet S ∩ U : Set X) → ℕ,
      ∀ g, ∀ A ⊆ {z | f z ≤ g}, IsOpen (U \ (Subtype.val '' A)) := by
  obtain ⟨B, _, hm, ho⟩ := Weak.out (X := X)
  let Z := (S ∩ U) \ cbDerivedSet S
  let D := cbDerivedSet S ∩ U
  have step (z : Z) (y : D) : ∃ n, z.val ∉ B y.val n := by
    obtain ⟨n, hn⟩ := (ho _).mp (isClosed_singleton (x := z.val)).isOpen_compl y.val
      (fun he ↦ z.property.2 ((mem_singleton_iff.mp he) ▸ y.property.1))
    exact ⟨n, fun h ↦ hn h rfl⟩
  choose f hf using step
  refine ⟨f, fun g A ha ↦ (ho _).mpr ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := (ho _).mp hu x hx.1
  by_cases hd : x ∈ cbDerivedSet S
  · let y : D := ⟨x, hd, hx.1⟩
    refine ⟨max n (g y), fun w hw ↦ ⟨hn (hm x (le_max_left _ _) hw), ?_⟩⟩
    rintro ⟨z, hz, rfl⟩
    exact hf z y (hm x (le_trans (show f z y ≤ g y from ha hz y) (le_max_right _ _)) hw)
  by_cases hxs : x ∈ S
  · obtain ⟨m, hm'⟩ := (ho _).mp isClosed_closure.isOpen_compl x
      (show x ∉ closure (S \ {x}) from fun h ↦ hd ⟨hxs, h⟩)
    refine ⟨max n m, fun w hw ↦ ⟨hn (hm x (le_max_left _ _) hw), ?_⟩⟩
    rintro ⟨z, hz, rfl⟩
    exact hm' (hm x (le_max_right _ _) hw) (subset_closure
      ⟨z.property.1.1, fun he ↦ hx.2 ⟨z, hz, he⟩⟩)
  obtain ⟨m, hm'⟩ := (ho _).mp hs.isOpen_compl x hxs
  refine ⟨max n m, fun w hw ↦ ⟨hn (hm x (le_max_left _ _) hw), ?_⟩⟩
  rintro ⟨z, _, rfl⟩
  exact hm' (hm x (le_max_right _ _) hw) z.property.1.1

end TopologyByExample.RadialMore.Weak
