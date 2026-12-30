/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowPair

/-!
# Compact-open topology on the two actions

A compact test restricts to compact tests on the two closed attachments.
Thus whenever the two actions account for all homeomorphisms the
compact-open topology is precisely the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

attribute [local instance] compactOpenHomeoTopology

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Extension from the two closed attachments is continuous. -/
theorem continuous_pairExtension (A : Design) :
    Continuous (pairExtension (S := S) (T := T) A) := by
  have hl : Continuous (fun p : (S ≃ₜ S) × (T ≃ₜ T) ↦ p.1.toContinuousMap) :=
    continuous_induced_dom.comp continuous_fst
  have hr : Continuous (fun p : (S ≃ₜ S) × (T ≃ₜ T) ↦ p.2.toContinuousMap) :=
    continuous_induced_dom.comp continuous_snd
  rw [continuous_induced_rng]
  refine continuous_iff_continuousAt.mpr fun p ↦ ContinuousMap.tendsto_nhds_compactOpen.mpr ?_
  intro K hk U hu hm
  have hs : MapsTo p.1.toContinuousMap (left ⁻¹' K) (left ⁻¹' U) :=
    fun _ hx ↦ hm hx
  have ht : MapsTo p.2.toContinuousMap (right ⁻¹' K) (right ⁻¹' U) :=
    fun _ hx ↦ hm hx
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp (hl.tendsto p) _
    (closed_left.isCompact_preimage hk) _ (hu.preimage continuous_left) hs,
    ContinuousMap.tendsto_nhds_compactOpen.mp (hr.tendsto p) _
    (closed_right.isCompact_preimage hk) _ (hu.preimage continuous_right) ht] with q hq hq'
  intro x hx
  cases x with
  | base b => exact hm hx
  | row r i => exact hm hx
  | left s => exact hq hx
  | right t => exact hq' hx

private theorem continuous_from_action {X Y Z : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] {i : X → Y}
    (hi : IsEmbedding i) {g : Z → (Y ≃ₜ Y)} (hg : Continuous g)
    {f : Z → (X ≃ₜ X)} (ha : ∀ z x, g z (i x) = i (f z x)) : Continuous f := by
  have h : Continuous (fun z ↦ (g z).toContinuousMap) := continuous_induced_dom.comp hg
  rw [continuous_induced_rng]
  refine continuous_iff_continuousAt.mpr fun z ↦ ContinuousMap.tendsto_nhds_compactOpen.mpr ?_
  intro K hk U hu hm
  obtain ⟨V, hv, rfl⟩ := hi.isInducing.isOpen_iff.mp hu
  have hmaps : MapsTo (g z).toContinuousMap (i '' K) V := by
    rintro _ ⟨x, hx, rfl⟩
    change g z (i x) ∈ V
    rw [ha]
    exact hm hx
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp (h.tendsto z) _
    (hk.image hi.continuous) _ hv hmaps] with w hw
  intro x hx
  change i (f w x) ∈ V
  rw [← ha]
  exact hw (mem_image_of_mem _ hx)

/-- The product of the compact-open groups parametrizes all homeomorphisms
homeomorphically when every homeomorphism is a pair of extensions. -/
theorem exists_pairHomeomorph (H : Surjective (pairExtension (S := S) (T := T) A)) :
    ∃ E : ((S ≃ₜ S) × (T ≃ₜ T)) ≃ₜ (Space A S T ≃ₜ Space A S T),
      ∀ p, E p = pairExtension A p := by
  let e := Equiv.ofBijective _ ⟨injective_pairExtension A, H⟩
  have he (g : Space A S T ≃ₜ Space A S T) : g = pairExtension A (e.symm g) :=
    (e.apply_symm_apply g).symm
  have hs : Continuous (fun g ↦ (e.symm g).1) := by
    refine continuous_from_action closed_left.isEmbedding continuous_id (fun g s ↦ ?_)
    exact congrArg (fun k : Space A S T ≃ₜ Space A S T ↦ k (left s)) (he g)
  have ht : Continuous (fun g ↦ (e.symm g).2) := by
    refine continuous_from_action closed_right.isEmbedding continuous_id (fun g t ↦ ?_)
    exact congrArg (fun k : Space A S T ≃ₜ Space A S T ↦ k (right t)) (he g)
  exact ⟨⟨e, continuous_pairExtension A, hs.prodMk ht⟩, fun _ ↦ rfl⟩

private theorem compactOpen_of_action {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {i : X → Y} (hi : IsEmbedding i) {g : (X ≃ₜ X) → (Y ≃ₜ Y)} (hg : Continuous g)
    (ha : ∀ f x, g f (i x) = i (f x)) (h : CompactOpenHomeoGroup Y) :
    CompactOpenHomeoGroup X := by
  refine ⟨continuous_from_action hi (h.continuous_comp.comp (hg.prodMap hg)) ?_,
    continuous_from_action hi (h.continuous_symm.comp hg) ?_⟩
  · intro p x
    change g p.2 (g p.1 (i x)) = i (p.2 (p.1 x))
    rw [ha, ha]
  · intro f x
    change (g f).symm (i x) = i (f.symm x)
    apply (g f).symm_apply_eq.mpr
    rw [ha, f.apply_symm_apply]

/-- Continuity of the group operations in the compact-open topology
is equivalent to continuity for both attachments. -/
theorem compactOpen_pair_iff (H : Surjective (pairExtension (S := S) (T := T) A)) :
    CompactOpenHomeoGroup (Space A S T) ↔ CompactOpenHomeoGroup S ∧ CompactOpenHomeoGroup T := by
  constructor
  · intro h
    exact ⟨compactOpen_of_action closed_left.isEmbedding
      ((continuous_pairExtension A).comp
        (continuous_id.prodMk (continuous_const (y := Homeomorph.refl T)))) (fun _ _ ↦ rfl) h,
      compactOpen_of_action closed_right.isEmbedding
        ((continuous_pairExtension A).comp
          ((continuous_const (y := Homeomorph.refl S)).prodMk continuous_id)) (fun _ _ ↦ rfl) h⟩
  · rintro ⟨hs, ht⟩
    obtain ⟨E, he⟩ := exists_pairHomeomorph H
    have hl := E.symm.continuous.fst
    have hr := E.symm.continuous.snd
    refine ⟨?_, ?_⟩
    · convert (continuous_pairExtension A).comp
        ((hs.continuous_comp.comp (hl.prodMap hl)).prodMk
          (ht.continuous_comp.comp (hr.prodMap hr))) using 1
      funext ⟨f, g⟩
      change f.trans g = pairExtension A
        ((E.symm f).1.trans (E.symm g).1, (E.symm f).2.trans (E.symm g).2)
      rw [← pairExtension_trans, ← he, ← he, E.apply_symm_apply, E.apply_symm_apply]
    · convert (continuous_pairExtension A).comp
        ((hs.continuous_symm.comp hl).prodMk (ht.continuous_symm.comp hr)) using 1
      funext f
      change f.symm = pairExtension A ((E.symm f).1.symm, (E.symm f).2.symm)
      rw [← pairExtension_symm, ← he, E.apply_symm_apply]

end TopologyByExample.CoreCube.Space
