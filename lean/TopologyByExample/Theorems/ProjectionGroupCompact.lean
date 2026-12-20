/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupOrbits
import all TopologyByExample.Theorems.ProjectionGroups
import Mathlib.Tactic.TypeStar

/-!
# Compact-open operations on abelian sums

A net tending to the identity eventually preserves the summand of every
point of any given compact set. In the abelian case the maps obtained by
patching on the crossing pairs therefore suffice to compute both operations
on every compact test set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.IndependentProjection

attribute [local instance] compactOpenHomeoTopology

variable {X Y Z I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] {l : Filter I}

private theorem eventually_preserves_on {f : I → (Z ≃ₜ Z)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl Z))) {A : Set Z} (ha : IsClopen A)
    {K : Set Z} (hk : IsCompact K) : ∀ᶠ i in l, ∀ z ∈ K, f i z ∈ A ↔ z ∈ A := by
  filter_upwards [tendsto_iff.mp hf _ (hk.inter_right ha.isClosed) A ha.isOpen
      (fun _ hx ↦ hx.2),
    tendsto_iff.mp hf _ (hk.inter_right ha.compl.isClosed) Aᶜ ha.compl.isOpen
      (fun _ hx ↦ hx.2)] with i hi ho z hz
  exact ⟨fun he ↦ by_contra fun hn ↦ ho ⟨hz, hn⟩ he, fun he ↦ hi ⟨hz, he⟩⟩

variable [AbelianHomeomorphismGroup (X ⊕ Y)]

private theorem patched_factors {f : I → ((X ⊕ Y) ≃ₜ (X ⊕ Y))}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∃ (p : I → (X ≃ₜ X)) (q : I → (Y ≃ₜ Y)),
      Tendsto p l (𝓝 (Homeomorph.refl X)) ∧ Tendsto q l (𝓝 (Homeomorph.refl Y)) ∧
      ∀ i z, (f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl) → (p i).sumCongr (q i) z = f i z := by
  have hp (i) : ∃ (g : X ≃ₜ X) (h : Y ≃ₜ Y),
      ∀ z, (f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl) → g.sumCongr h z = f i z := by
    obtain ⟨k, hk, he⟩ :=
      (fixedCrossings_of_abelian isClopen_range_inl).restrict isClopen_range_inl (f i)
    obtain ⟨g, h, rfl⟩ := exists_sumCongr_of_preserves k hk
    exact ⟨g, h, he⟩
  choose p q he using hp
  refine ⟨p, q, tendsto_iff.mpr ?_, tendsto_iff.mpr ?_, he⟩
  · intro K hK U hU hKU
    filter_upwards [tendsto_iff.mp hf _ (hK.image continuous_inl) _
      (isOpenMap_inl _ hU) (image_mono (show K ⊆ U from hKU))] with i hi x hx
    have hm := hi (mem_image_of_mem Sum.inl hx)
    have hside := iff_of_true (image_subset_range _ _ hm)
      (mem_range_self (f := (Sum.inl : X → X ⊕ Y)) x)
    rw [← he i (Sum.inl x) hside] at hm
    exact (Sum.inl_injective.mem_set_image).mp hm
  intro K hK U hU hKU
  filter_upwards [tendsto_iff.mp hf _ (hK.image continuous_inr) _
    (isOpenMap_inr _ hU) (image_mono (show K ⊆ U from hKU))] with i hi y hy
  have hm := hi (mem_image_of_mem Sum.inr hy)
  have hside : f i (Sum.inr y) ∈ range Sum.inl ↔ Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := by
    apply not_iff_not.mp
    change _ ∈ (range Sum.inl)ᶜ ↔ _ ∈ (range Sum.inl)ᶜ
    rw [compl_range_inl]
    exact iff_of_true (image_subset_range _ _ hm) (mem_range_self y)
  rw [← he i (Sum.inr y) hside] at hm
  exact (Sum.inr_injective.mem_set_image).mp hm

/-- Compact-open group operations pass to the sum whenever the group of the sum is abelian. -/
theorem compactOpen_sum_of_abelian [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y] :
    CompactOpenHomeoGroup (X ⊕ Y) := by
  let A := range (Sum.inl : X → X ⊕ Y)
  have ha : IsClopen A := isClopen_range_inl
  have hc := fixedCrossings_of_abelian ha
  apply compactOpenHomeoGroup_of_tendsto_id
  · intro I l f g hf hg
    obtain ⟨p, q, hp, hq, ep⟩ := patched_factors hf
    obtain ⟨r, s, hr, hs, er⟩ := patched_factors hg
    have h := sum_tendsto (tendsto_comp_id hp hr) (tendsto_comp_id hq hs)
    refine tendsto_iff.mpr fun K hK U hU hKU ↦ ?_
    filter_upwards [tendsto_iff.mp h K hK U hU hKU, eventually_preserves_on hf ha hK,
      eventually_preserves_on hg ha hK] with i hi ef eg z hz
    have eh : g i (f i z) ∈ A ↔ z ∈ A := by
      by_contra hn
      have e := hc z ((f i).trans (g i)) hn ((p i).sumCongr (q i)) (by
        rintro (x | y)
        · exact iff_of_true (mem_range_self (p i x)) (mem_range_self x)
        change Sum.inr (q i y) ∈ A ↔ Sum.inr y ∈ A
        simp [A])
      rw [ep i z (ef z hz)] at e
      exact hn (by rw [e]; exact eg z hz)
    rw [Homeomorph.trans_apply, ← er i _ (eh.trans (ef z hz).symm), ← ep i z (ef z hz)]
    have hi' := hi hz
    rw [← Homeomorph.sumCongr_trans] at hi'
    exact hi'
  intro I l f hf
  obtain ⟨p, q, hp, hq, ep⟩ := patched_factors hf
  have h := sum_tendsto (tendsto_symm_id hp) (tendsto_symm_id hq)
  refine tendsto_iff.mpr fun K hK U hU hKU ↦ ?_
  filter_upwards [tendsto_iff.mp h K hK U hU hKU,
    eventually_preserves_on hf ha hK] with i hi ef z hz
  have eh : f i ((f i).symm z) ∈ A ↔ (f i).symm z ∈ A := by
    have e := hc.square ha (f i) ((f i).symm z)
    rw [(f i).apply_symm_apply] at e ⊢
    exact (ef z hz).symm.trans e
  have e : ((p i).sumCongr (q i)).symm z = (f i).symm z := by
    rw [Homeomorph.symm_apply_eq, ep i _ eh, Homeomorph.apply_symm_apply]
  rw [← e]
  exact hi hz

end TopologyByExample.IndependentProjection
