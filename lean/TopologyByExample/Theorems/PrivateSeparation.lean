/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.SmallClasses

/-!
# Separation and compactness in private extensions

To separate two separated sets, separate their traces on the original space,
expand the open neighbourhoods and remove the opposite closures. Any points
still to be covered are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem enlarge {U : Set X} {A B : Set (PrivateExtension X)}
    (hu : IsOpen U) (ha : base ⁻¹' A ⊆ U) (hd : Disjoint A (closure B)) :
    IsOpen ((expand U \ closure B) ∪ A) := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  have interiorPart (h : z ∈ expand U \ closure B) :=
    mem_of_superset (((open_expand hu).sdiff isClosed_closure).mem_nhds h)
      (subset_union_left (t := A))
  rcases hz with h | h
  · exact interiorPart h
  cases z with
  | base x => exact interiorPart ⟨ha h, disjoint_left.mp hd h⟩
  | leaf x i =>
    exact mem_of_superset ((open_leaf x i).mem_nhds rfl) (singleton_subset_iff.mpr (.inr h))

private theorem lift_separation {A B : Set (PrivateExtension X)}
    (hab : Disjoint (closure A) B) (hba : Disjoint A (closure B))
    (h : SeparatedNhds (base ⁻¹' A) (base ⁻¹' B)) : SeparatedNhds A B := by
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := h
  refine ⟨_, _, enlarge hu ha hba, enlarge hv hb hab.symm, subset_union_right,
    subset_union_right, disjoint_left.mpr ?_⟩
  rintro z (hz | hz) (ht | ht)
  · exact disjoint_left.mp hd (show proj z ∈ U from hz.1) ht.1
  · exact hz.2 (subset_closure ht)
  · exact ht.2 (subset_closure hz)
  exact disjoint_left.mp hab (subset_closure hz) ht

/-- Normality is preserved and reflected. -/
theorem normal_iff : NormalSpace (PrivateExtension X) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ embedding.normalSpace, fun _ ↦ ⟨fun A B ha hb hd ↦ ?_⟩⟩
  exact lift_separation (by rwa [ha.closure_eq]) (by rwa [hb.closure_eq])
    (normal_separation (ha.preimage embedding.continuous) (hb.preimage embedding.continuous)
      (hd.preimage base))

/-- Complete normality is preserved and reflected. -/
theorem completelyNormal_iff : CompletelyNormalSpace (PrivateExtension X) ↔
    CompletelyNormalSpace X := by
  refine ⟨fun _ ↦ embedding.isInducing.completelyNormalSpace, fun _ ↦ ⟨fun A B h k ↦
    separatedNhds_iff_disjoint.mp (lift_separation h k ?_)⟩⟩
  exact separatedNhds_iff_disjoint.mpr (completely_normal
    ((h.preimage base).mono_left (embedding.continuous.closure_preimage_subset A))
    ((k.preimage base).mono_right (embedding.continuous.closure_preimage_subset B)))

/-- Closed compact neighbourhoods pull back under projection. -/
theorem locallyRelativelyCompact_iff : LocallyRelativelyCompactSpace (PrivateExtension X) ↔
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun _ ↦ embedding.locallyRelativelyCompactSpace,
    fun h ↦ locallyRelativelyCompactSpace_iff_closed.mpr fun z ↦ ?_⟩
  obtain ⟨K, hm, hc, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h (proj z)
  exact ⟨expand K, continuous_proj.continuousAt.preimage_mem_nhds hm,
    hc.preimage continuous_proj, compact_expand hk⟩

/-- The projection is finite-to-one and the inclusion is a section. -/
theorem anticompact_iff : AnticompactSpace (PrivateExtension X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    exact ⟨fun K hk ↦ (finite_image_iff embedding.injective.injOn).mp
      (h.finite_of_isCompact _ (hk.image embedding.continuous))⟩
  intro h
  refine ⟨fun K hk ↦ ?_⟩
  have hf := h.finite_of_isCompact _ (hk.image continuous_proj)
  refine ((hf.image base).union ((hf.image (leaf · false)).union
    (hf.image (leaf · true)))).subset ?_
  rintro (x | ⟨x, _ | _⟩) hx
  · exact .inl ⟨_, ⟨_, hx, rfl⟩, rfl⟩
  · exact .inr (.inl ⟨_, ⟨_, hx, rfl⟩, rfl⟩)
  · exact .inr (.inr ⟨_, ⟨_, hx, rfl⟩, rfl⟩)

/-- A leaf makes its original point an accumulation point. -/
theorem limitPointCompact_iff :
    (∀ S : Set (PrivateExtension X), S.Infinite → ∃ z, AccPt z (𝓟 S)) ↔
      (∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) := by
  refine ⟨fun h S hs ↦ PointExtension.acc embedding
    (h _ (hs.image embedding.injective.injOn)), fun h S hs ↦ ?_⟩
  by_cases hS : S ⊆ range base
  · obtain ⟨x, hx⟩ := h _ (hs.preimage hS)
    refine ⟨base x, ?_⟩
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot,
      embedding.isEmbedding.closure_eq_preimage_closure_image] at hx
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
    refine closure_mono ?_ hx
    rintro _ ⟨y, ⟨hy, hne⟩, rfl⟩
    exact ⟨hy, fun he ↦ hne (base.inj he)⟩
  obtain ⟨z, hz, hnot⟩ := not_subset.mp hS
  refine ⟨base (proj z), ?_⟩
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
  exact mem_closure_iff.mpr fun U ho hu ↦
    ⟨z, expand_subset ho hu, hz, fun he ↦ hnot ⟨_, Eq.symm he⟩⟩

end TopologyByExample.PrivateExtension
