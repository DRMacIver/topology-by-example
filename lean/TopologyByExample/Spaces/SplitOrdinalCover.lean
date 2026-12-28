/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitOrdinal
public import TopologyByExample.Theorems.ClosureCovers

/-!
# H-closedness of the ordinal with a split endpoint

Use compactness of the full ordinal interval on each side separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample.SplitOrdinal

open Space

private theorem cover_side {C : Set (Set Space)} (ho : ∀ U ∈ C, IsOpen U)
    (hc : ⋃₀ C = univ) (b : Bool) :
    ∃ S ⊆ C, S.Finite ∧ ∀ d, ∃ U ∈ S, leaf b d ∈ U := by
  choose A ha hx using fun z : Space ↦ mem_sUnion.mp (hc.ge (mem_univ z))
  choose V hv hy he using fun y : Index ↦
    (ho _ (ha (root b y))).2 b y (hx (root b y))
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V hv fun y _ ↦
    mem_iUnion.mpr ⟨y, hy y⟩
  let E := {d : Index × ℝ | ∀ t ∈ F, leaf b d ∉ A (root b t)}
  have hE : E.Finite := by
    have hh := (eventually_all_finite F.finite_toSet).mpr fun t _ ↦ he t
    refine (eventually_cofinite.mp hh).subset ?_
    intro d hd hm
    obtain ⟨t, ht, hd'⟩ := mem_iUnion₂.mp (hf (mem_univ d.1))
    exact hd t ht (hm t ht hd')
  refine ⟨(A ∘ root b) '' F ∪ (A ∘ leaf b) '' E, ?_,
    (F.finite_toSet.image _).union (hE.image _), fun d ↦ ?_⟩
  · exact union_subset (image_subset_iff.mpr fun _ _ ↦ ha _)
      (image_subset_iff.mpr fun _ _ ↦ ha _)
  by_cases hd : d ∈ E
  · exact ⟨_, Or.inr (mem_image_of_mem _ hd), hx (leaf b d)⟩
  unfold E at hd
  simp only [mem_ofPred_eq, not_forall, not_not] at hd
  obtain ⟨t, ht, hm⟩ := hd
  exact ⟨_, Or.inl (mem_image_of_mem _ (show t ∈ (F : Set Index) from ht)), hm⟩

/-- The finitely many choices covering the leaves suffice upon taking closures. -/
theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun C ho hc ↦ ?_⟩
  choose S hs hf hh using cover_side ho hc
  let A := ⋃ b, S b
  have hA : A.Finite := finite_iUnion hf
  have hd : Dense (⋃₀ A) := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    obtain ⟨b, d, hx⟩ := exists_leaf hu.isGδ hn
    obtain ⟨V, hv, h⟩ := hh b d
    exact ⟨_, hx, mem_sUnion.mpr ⟨V, mem_iUnion.mpr ⟨b, hv⟩, h⟩⟩
  refine ⟨A, iUnion_subset hs, hA, fun x ↦ ?_⟩
  have hx := hd x
  rw [hA.closure_sUnion] at hx
  obtain ⟨U, hu, h⟩ := mem_iUnion₂.mp hx
  exact ⟨U, hu, h⟩

end TopologyByExample.SplitOrdinal
