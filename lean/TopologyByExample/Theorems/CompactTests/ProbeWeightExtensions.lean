/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeightMaps

/-!
# Probe weights in extensions and compactifications

An infinite probe image in an extension by a closed remainder gives a probe
of at most the same weight in the original space or in the remainder, or an
injective sequence of original points converging to a remainder point. All
three alternatives suffice for any infinite bound. A finite remainder need
not be closed, and no separation assumption is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology Filter

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals

universe u

variable {X Y K : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace K]
  {κ : Cardinal.{u}} {e : X → Y}

private theorem finite_inter_range [CompactSpace K] [T2Space K] (hw : weight K ≤ κ)
    (g : C(K, Y)) (he : IsEmbedding e) (hn : ¬ HasProbeAtMost X κ) {C : Set Y}
    (hc : IsClosed C) (hs : range g ∩ C ⊆ range e) : (range g ∩ C).Finite := by
  let L := g ⁻¹' C
  have := isCompact_iff_compactSpace.mp (hc.preimage g.continuous).isCompact
  have hex (x : L) : ∃ y : X, e y = g x.val := hs ⟨mem_range_self _, x.property⟩
  choose f hf using hex
  have hfc : Continuous f := by
    rw [he.isInducing.continuous_iff, show e ∘ f = g ∘ Subtype.val from funext hf]
    exact g.continuous.comp continuous_subtypeVal
  have hfin : (range f).Finite := by
    by_contra hi
    exact hn ⟨L, inferInstance, inferInstance, inferInstance, (weight_subtype_le L).trans hw,
      ⟨f, hfc⟩, hi⟩
  refine (hfin.image e).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨_, mem_range_self _, hf ⟨k, hk⟩⟩

private theorem sequence_to_finite_set {D F : Set Y} (hd : D.Infinite) (hf : F.Finite)
    (h : ∀ C : Set Y, IsClosed C → (∀ p ∈ F, p ∉ C) → (D ∩ C).Finite) :
    ∃ p ∈ F, ∃ a : ℕ → Y, Function.Injective a ∧ range a ⊆ D ∧ Tendsto a atTop (𝓝 p) := by
  induction F, hf using Set.Finite.induction_on generalizing D with
  | empty =>
    exact (hd ((h univ isClosed_univ (by simp)).subset (fun _ hx ↦ ⟨hx, trivial⟩))).elim
  | @insert p F _ _ ih =>
    by_cases hp : ∀ U : Set Y, IsOpen U → p ∈ U → (D \ U).Finite
    · have := hd.to_subtype
      let a := Infinite.natEmbedding D
      let b := (Subtype.val : D → Y) ∘ a
      have hb : Function.Injective b := Subtype.val_injective.comp a.injective
      refine ⟨p, mem_insert _ _, b, hb, range_subset_iff.mpr fun n ↦ (a n).property, ?_⟩
      rw [← Nat.cofinite_eq_atTop]
      intro V hv
      obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hv
      refine mem_cofinite.mpr (((hp U ho hu).preimage hb.injOn).subset ?_)
      exact fun n hn ↦ ⟨(a n).property, fun hu ↦ hn (hs hu)⟩
    · push Not at hp
      obtain ⟨U, ho, hu, hi⟩ := hp
      have h' (C : Set Y) (hc : IsClosed C) (hs : ∀ y ∈ F, y ∉ C) :
          ((D \ U) ∩ C).Finite := by
        refine (h (C ∩ Uᶜ) (hc.inter ho.isClosed_compl) ?_).subset ?_
        · rintro y (rfl | hy) hyc
          · exact hyc.2 hu
          · exact hs _ hy hyc.1
        · exact fun _ hy ↦ ⟨hy.1.1, hy.2, hy.1.2⟩
      obtain ⟨y, hy, a, ha, hsub, ht⟩ := ih hi h'
      exact ⟨y, mem_insert_of_mem _ hy, a, ha, hsub.trans sdiff_subset, ht⟩

/-- An extension by a closed or finite remainder admits a probe exactly when
one of its parts does or a sequence crosses from the space to its remainder
and the bound is at least countable. In particular this applies to any
Hausdorff compactification of a locally compact space. -/
theorem hasProbeAtMost_extension_iff (he : IsEmbedding e)
    (hr : IsClosed (range e)ᶜ ∨ (range e)ᶜ.Finite) :
    HasProbeAtMost Y κ ↔ HasProbeAtMost X κ ∨ HasProbeAtMost ((range e)ᶜ : Set Y) κ ∨
      (ℵ₀ ≤ κ ∧ ∃ p ∉ range e, ∃ a : ℕ → X, Function.Injective a ∧
        Tendsto (e ∘ a) atTop (𝓝 p)) := by
  constructor
  · intro h
    refine or_iff_not_imp_left.mpr fun hx ↦ or_iff_not_imp_left.mpr fun hy ↦ ⟨h.aleph0_le, ?_⟩
    obtain ⟨K, _, _, _, hw, g, hi⟩ := h
    let F := range g ∩ (range e)ᶜ
    have hf : F.Finite := by
      rcases hr with hc | hf
      · exact finite_inter_range hw g IsEmbedding.subtypeVal hy hc
          (by rw [Subtype.range_val]; exact inter_subset_right)
      · exact hf.subset inter_subset_right
    have hfin (C : Set Y) (hc : IsClosed C) (hs : ∀ p ∈ F, p ∉ C) :
        ((range g \ F) ∩ C).Finite := by
      refine (finite_inter_range hw g he hx hc ?_).subset fun _ h ↦ ⟨h.1.1, h.2⟩
      exact fun _ h ↦ by_contra fun hn ↦ hs _ ⟨h.1, hn⟩ h.2
    obtain ⟨p, hp, b, hb, hs, ht⟩ := sequence_to_finite_set (hi.sdiff hf) hf hfin
    have hex (n : ℕ) : ∃ x : X, e x = b n := by
      have hn := hs (mem_range_self n)
      exact Classical.byContradiction fun hne ↦ hn.2 ⟨hn.1, hne⟩
    choose a ha using hex
    have heq : e ∘ a = b := funext ha
    exact ⟨p, hp.2, a, Function.Injective.of_comp (heq.symm ▸ hb : Function.Injective (e ∘ a)),
      heq.symm ▸ ht⟩
  · rintro (hx | hy | ⟨hl, p, -, a, ha, ht⟩)
    · exact hx.map_of_injective he.continuous he.injective
    · exact hy.map_of_injective continuous_subtypeVal Subtype.val_injective
    · exact (hasProbeAtMost_aleph0_iff.mpr ⟨e ∘ a, p, he.injective.comp ha, ht⟩).mono hl

/-- The only way adjoining a point at infinity can introduce a smaller bound
is through an injective sequence escaping every closed compact set. -/
theorem hasProbeAtMost_onePoint_iff :
    HasProbeAtMost (OnePoint X) κ ↔ HasProbeAtMost X κ ∨
      (ℵ₀ ≤ κ ∧ ∃ a : ℕ → X, Function.Injective a ∧ Tendsto a atTop (coclosedCompact X)) := by
  rw [hasProbeAtMost_extension_iff OnePoint.isOpenEmbedding_coe.isEmbedding
    (.inl OnePoint.isOpen_range_coe.isClosed_compl)]
  apply or_congr_right
  rw [OnePoint.compl_range_coe]
  have hn : ¬ HasProbeAtMost ({OnePoint.infty} : Set (OnePoint X)) κ := by
    rintro ⟨K, _, _, _, _, g, hi⟩
    exact hi (toFinite _)
  rw [or_iff_right hn]
  simp only [OnePoint.notMem_range_coe_iff, exists_eq_left, ← OnePoint.comap_coe_nhds_infty,
    tendsto_comap_iff]

end TopologyByExample.CondensedTopology.Weight
