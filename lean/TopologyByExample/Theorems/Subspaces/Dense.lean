/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Passing properties from a dense subspace to the ambient space

Continuous real functions can be tested on the dense image. A dense image
also detects nonempty open sets, so that many covering and category
properties pass to the ambient space without any separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- The closure of a hyperconnected image is hyperconnected. -/
theorem hyperconnected_of_dense [PreirreducibleSpace Y] (hf : Continuous f) (hd : DenseRange f) :
    PreirreducibleSpace X := by
  have h := (PreirreducibleSpace.isPreirreducible_univ (X := Y)).image f hf.continuousOn
  rw [image_univ] at h
  exact ⟨hd.closure_eq ▸ h.closure⟩

/-- The image of a generic point is generic when the image is dense. -/
theorem generic_of_dense [h : HasGenericPoint Y] (hf : Continuous f) (hd : DenseRange f) :
    HasGenericPoint X := by
  obtain ⟨y, hy⟩ := h.out
  have hs : range f ⊆ closure {f y} := by
    rintro _ ⟨z, rfl⟩
    exact ((hy z).map hf).mem_closure
  exact ⟨f y, fun x ↦ specializes_iff_mem_closure.mpr
    (closure_minimal hs isClosed_closure (hd x))⟩

/-- Constancy on a dense image suffices to test constancy of a continuous real function. -/
theorem stronglyConnected_of_dense [h : StronglyConnectedSpace Y] (hf : Continuous f)
    (hd : DenseRange f) : StronglyConnectedSpace X := by
  constructor
  intro g x z
  refine hd.induction_on x (isClosed_eq g.continuous continuous_const) fun y ↦ ?_
  refine hd.induction_on z (isClosed_eq continuous_const g.continuous) fun w ↦ ?_
  exact h.apply_eq_apply ⟨g ∘ f, g.continuous.comp hf⟩ y w

/-- Upper and lower bounds on a dense image extend by closedness. -/
theorem pseudocompact_of_dense [h : PseudocompactSpace Y] (hf : Continuous f) (hd : DenseRange f) :
    PseudocompactSpace X := by
  constructor
  intro g
  obtain ⟨⟨b, hb⟩, ⟨a, ha⟩⟩ := h.bddAbove_and_bddBelow_range ⟨g ∘ f, g.continuous.comp hf⟩
  constructor
  · refine ⟨b, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact hd.induction_on x (isClosed_le g.continuous continuous_const)
      (fun y ↦ hb (mem_range_self y))
  · refine ⟨a, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact hd.induction_on x (isClosed_le continuous_const g.continuous)
      (fun y ↦ ha (mem_range_self y))

/-- Distinct disjoint nonempty open sets have distinct nonempty traces. -/
theorem ccc_of_dense (hf : Continuous f) (hd : DenseRange f)
    (h : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S ho hp
  have hn (U) (hu : U ∈ S) : (f ⁻¹' U).Nonempty := by
    obtain ⟨_, hm, y, rfl⟩ := hd.inter_open_nonempty _ (ho _ hu).1 (ho _ hu).2
    exact ⟨y, hm⟩
  have hi : InjOn (preimage f) S := by
    intro U hu V hv he
    by_contra hne
    obtain ⟨y, hy⟩ := hn U hu
    exact disjoint_left.mp (hp hu hv hne) hy (he ▸ hy : y ∈ f ⁻¹' V)
  apply countable_of_injective_of_countable_image hi
  apply h
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(ho _ hu).1.preimage hf, hn _ hu⟩
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ hne
  exact (hp hu hv (fun he ↦ hne (congrArg _ he))).preimage f

/-- A countable family with dense union on the subspace has dense union in the space. -/
theorem weaklyLindelof_of_dense [WeaklyLindelofSpace Y] (hf : Continuous f) (hd : DenseRange f) :
    WeaklyLindelofSpace X := by
  constructor
  intro S ho hc
  obtain ⟨A, ha, hm⟩ := WeaklyLindelofSpace.elim (fun U : S ↦ f ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage hf) fun y ↦ by
      obtain ⟨U, hu, hy⟩ := mem_sUnion.mp (show f y ∈ ⋃₀ S by rw [hc]; trivial)
      exact ⟨⟨_, hu⟩, hy⟩
  refine ⟨_, image_subset_iff.mpr (fun U _ ↦ U.property), ha.image Subtype.val,
    (hd.dense_image hf hm).mono ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨U, hu, hy⟩ := mem_iUnion₂.mp hy
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem Subtype.val hu, hy⟩

private theorem dense_trace (hf : IsEmbedding f) (hd : DenseRange f) {U : Set X}
    (ho : IsOpen U) (hu : Dense U) : Dense (f ⁻¹' U) := by
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨y, hy⟩
  obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hv
  obtain ⟨_, hx, z, rfl⟩ := hd.inter_open_nonempty _ (hw.inter ho)
    (dense_iff_inter_open.mp hu _ hw ⟨f y, hy⟩)
  exact ⟨z, hx⟩

/-- The intersection of countably many dense open sets has dense trace. -/
theorem baire_of_dense [BaireSpace Y] (hf : IsEmbedding f) (hd : DenseRange f) : BaireSpace X := by
  constructor
  intro U ho hu
  have h := BaireSpace.baire_property (fun n ↦ f ⁻¹' U n)
    (fun n ↦ (ho n).preimage hf.continuous) (fun n ↦ dense_trace hf hd (ho n) (hu n))
  rw [← preimage_iInter] at h
  exact (hd.dense_image hf.continuous h).mono (image_preimage_subset _ _)

/-- The trace of a residual set is residual, so a second-category subspace suffices. -/
theorem secondCategory_of_dense (hf : IsEmbedding f) (hd : DenseRange f)
    (h : ¬IsMeagre (univ : Set Y)) : ¬IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨S, ho, hs, hc, ht⟩ := mem_residual_iff.mp hm
  apply h
  apply mem_residual_iff.mpr
  refine ⟨_, ?_, ?_, hc.image (preimage f), ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact (ho _ hu).preimage hf.continuous
  · rintro _ ⟨U, hu, rfl⟩
    exact dense_trace hf hd (ho _ hu) (hs _ hu)
  intro y hy _
  exact ht (mem_sInter.mpr fun U hu ↦
    (mem_sInter.mp hy _ (mem_image_of_mem (preimage f) hu) : f y ∈ U)) (mem_univ _)

end TopologyByExample.Subspaces
