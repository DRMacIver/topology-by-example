/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalDevelopments.LocalDevelopment

/-!
# Pasting Gδ sets over a submetacompact base

Write a set locally as an intersection of decreasing open sets. If a point
is outside the set, at a stage of finite order only finitely many local tests
can include it. One common bound excludes it from all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem open_image {f : X → Y} (hf : IsOpenEmbedding f) {A : Set X} (hA : IsGδ A) :
    IsGδ (f '' A) := by
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp hA
  rw [he, hf.injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hu n)

/-- Test a Gδ condition over neighbourhoods in a submetacompact base. The
domain of the map is arbitrary. -/
theorem over_base [SubmetacompactSpace X] {f : Y → X} (hf : Continuous f) {A : Set Y}
    (hl : ∀ x : X, ∃ U ∈ 𝓝 x, IsGδ (A ∩ f ⁻¹' U)) : IsGδ A := by
  let P (U : Set X) := ∀ W ⊆ U, IsOpen W → IsGδ (A ∩ f ⁻¹' W)
  have hp : ∀ x : X, ∃ U ∈ 𝓝 x, P U := by
    intro x
    obtain ⟨U, hu, h⟩ := hl x
    refine ⟨U, hu, fun W hs ho ↦ ?_⟩
    have he : A ∩ f ⁻¹' U ∩ f ⁻¹' W = A ∩ f ⁻¹' W := by
      rw [inter_assoc, inter_eq_self_of_subset_right (preimage_mono hs)]
    exact he ▸ h.inter (ho.preimage hf).isGδ
  obtain ⟨V, hv, hc, finite⟩ := refinement P (fun hs h _ he ↦ h _ (he.trans hs)) hp
  choose B ho he using fun n v h ↦
    isGδ_iff_eq_iInter_nat.mp ((hv n v h).2 v Subset.rfl (hv n v h).1)
  let W (n k : ℕ) := ⋃ (v : Set X) (h : v ∈ V n), f ⁻¹' v ∩ ⋂ i ≤ k, B n v h i
  have hw : ∀ n k, IsOpen (W n k) := fun n k ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun h ↦
    ((hv n v h).1.preimage hf).inter
      ((finite_Iic k).isOpen_biInter fun i _ ↦ ho n v h i)
  have hA : A = ⋂ n, ⋂ k, W n k := by
    ext y
    simp only [mem_iInter]
    constructor
    · intro hy n k
      obtain ⟨v, h, hxv⟩ := Refinements.member (hc n) (f y)
      have hm : y ∈ A ∩ f ⁻¹' v := ⟨hy, hxv⟩
      rw [he n v h] at hm
      exact mem_iUnion₂.mpr ⟨v, h, hxv, mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp hm i⟩
    intro hy
    by_contra ha
    obtain ⟨n, hn⟩ := finite (f y)
    have hh : ∀ᶠ k in atTop, ∀ v ∈ {v ∈ V n | f y ∈ v}, ∀ h : v ∈ V n,
        y ∉ ⋂ i ≤ k, B n v h i := by
      refine (eventually_all_finite hn).mpr fun v hv ↦ ?_
      have h : y ∉ A ∩ f ⁻¹' v := fun hu ↦ ha hu.1
      rw [he n v hv.1, mem_iInter] at h
      obtain ⟨i, hi⟩ := not_forall.mp h
      filter_upwards [eventually_ge_atTop i] with k hk
      exact fun _ hu ↦ hi (mem_iInter₂.mp hu i hk)
    obtain ⟨k, hk⟩ := hh.exists
    obtain ⟨v, h, hz, hzy⟩ := mem_iUnion₂.mp (hy n k)
    exact hk v ⟨h, hz⟩ h hzy
  rw [hA]
  exact IsGδ.iInter fun n ↦ IsGδ.iInter fun k ↦ (hw n k).isGδ

end TopologyByExample.HalfLineBridges
