/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Sampling
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakGeneration

/-!
# Coordinate projections for weakly compactly generated spaces

On a weakly compact generator, approximate finite coordinate data can
be matched exactly and simultaneously. This yields a single choice
rule so that every stable set has a contractive projection onto its
closed linear span. The projections preserve a common family of norming
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K D : Set E} {f : E → StrongDual ℝ E}

/-- Weak compactness upgrades finite samples to an exact matching vector
in the closed span of the sampling set. -/
theorem SamplesOn.exists_match (h : SamplesOn K f D) (hc : IsCompact (toWeakSpace ℝ E '' K))
    (x : E) (hx : x ∈ K) :
    ∃ y ∈ (Submodule.span ℝ D).topologicalClosure, ∀ v ∈ D, f v y = f v x := by
  classical
  rcases D.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact ⟨0, Submodule.zero_mem _, by simp⟩
  let W := toWeakSpace ℝ E
  let X := (Submodule.span ℝ D).topologicalClosure
  let S := W '' K ∩ W '' (X : Set E)
  have hS : IsCompact S := hc.inter_right
    (isClosed_weak_image (Submodule.isClosed_topologicalClosure _) X.convex)
  let F (t : Finset D) := S ∩ ⋂ v ∈ t,
    {y : WeakSpace ℝ E | WeakSpace.pairing ℝ E y (f v.val) = f v.val x}
  have hm : Antitone F := fun _ _ ht ↦
    inter_subset_inter_right _ (biInter_subset_biInter_left ht)
  have hcl (t : Finset D) : IsClosed (F t) := by
    refine hS.isClosed.inter (isClosed_biInter fun v _ ↦ ?_)
    exact isClosed_eq (by fun_prop) continuous_const
  have hn (t : Finset D) : (F t).Nonempty := by
    let T := (insert (⟨z, hz⟩ : D) t).map (Function.Embedding.subtype _)
    let g (y : WeakSpace ℝ E) (v : T) := WeakSpace.pairing ℝ E y (f v.val)
    have hg : Continuous g := continuous_pi fun _ ↦ by unfold g; fun_prop
    have hsub : sampleMap f T '' (K ∩ D) ⊆ g '' S := by
      rintro _ ⟨a, ⟨ha, hd⟩, rfl⟩
      have hm' : a ∈ X := (Submodule.span ℝ D).le_topologicalClosure (Submodule.subset_span hd)
      exact ⟨W a, ⟨mem_image_of_mem _ ha, mem_image_of_mem _ hm'⟩, rfl⟩
    have hn : T.Nonempty := (Finset.insert_nonempty _ _).map
    have hh := h T hn (Finset.map_subtype_subset _) (mem_image_of_mem _ hx)
    obtain ⟨y, hy, he⟩ := closure_minimal hsub (hS.image hg).isClosed hh
    refine ⟨y, hy, mem_iInter₂.mpr fun v hv ↦ ?_⟩
    have hv' : v.val ∈ T := Finset.mem_map.mpr ⟨v, Finset.mem_insert_of_mem hv, rfl⟩
    exact congrFun he ⟨v.val, hv'⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    hm.directed_ge hn (fun t ↦ hS.of_isClosed_subset (hcl t) inter_subset_left) hcl
  obtain ⟨y, hy', rfl⟩ := (mem_iInter.mp hy ∅).1.2
  refine ⟨y, hy', fun v hv ↦ ?_⟩
  let w : D := ⟨v, hv⟩
  exact mem_iInter₂.mp (mem_iInter.mp hy {w}).2 w (Finset.mem_singleton_self w)

/-- Every weakly compactly generated Banach space admits compatible
coordinate projections onto all subspaces obtained from one finitary hull. -/
theorem IsWeaklyCompactlyGenerated.exists_projection_rule [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) :
    ∃ (f : E → StrongDual ℝ E) (A : Finset E → Set E),
      A ∅ = ∅ ∧ (∀ T, (A T).Countable) ∧
      ∀ D, StableUnder A D → Nonempty (CoordinateProjection f D) := by
  obtain ⟨K, hc, hd⟩ := h
  obtain ⟨f, A, hz, ha, he⟩ := exists_sampling_rule K
  refine ⟨f, A, hz, ha, fun D hD ↦ ?_⟩
  obtain ⟨hn, hs⟩ := he D hD
  exact hn.exists_coordinateProjection hd (hs.exists_match hc)

end TopologyByExample.Banach
