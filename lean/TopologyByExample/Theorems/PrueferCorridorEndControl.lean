/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferCorridorDisjoint

/-!
# Supported motions preserve a missing end

Suppose compact motion supports lie in a sequence of regions that shrink, under
a continuous map, to a point missing from its range. A motion preserving those
regions and fixing the complement of its compact supports preserves convergence
to that missing point. The inverse of a homeomorphism has the same property.

The proof excludes the image of finitely many compact supports and uses the
prescribed smallness of every remaining region.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Z]
  {π : Y → Z} {z : Z} {V K : ℕ → Set Y} {H : Y → Y}

/-- A neighborhood of the missing end can be tightened so that the motion takes its
inverse image into the inverse image of the original neighborhood. -/
theorem motion_end_neighborhood (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {U : Set Z} (hU : U ∈ 𝓝 z) :
    ∃ W ∈ 𝓝 z, π ⁻¹' W ⊆ (π ∘ H) ⁻¹' U := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hshrink U hU)
  let F := ⋃ n ∈ Finset.range N, K n
  have hF : IsCompact F := (Finset.range N).isCompact_biUnion fun n _ ↦ hK n
  have hzF : z ∉ π '' F := fun ⟨y, _, hy⟩ ↦ hz ⟨y, hy⟩
  refine ⟨U ∩ (π '' F)ᶜ, inter_mem hU ((hF.image hπ).isClosed.isOpen_compl.mem_nhds hzF), ?_⟩
  intro y hy
  by_cases hmem : y ∈ ⋃ n, K n
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    have hNn : N ≤ n := by
      by_contra hlt
      apply hy.2
      refine ⟨y, ?_, rfl⟩
      exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (lt_of_not_ge hlt), hn⟩⟩
    exact hN n hNn (hpres n (hKV n hn))
  · change π (H y) ∈ U
    rw [hfix hmem]
    exact hy.1

/-- A supported region-preserving motion preserves convergence to the missing end. -/
theorem tendsto_motion_end (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {A : Type*} {l : Filter A} {u : A → Y} (hu : Tendsto (π ∘ u) l (𝓝 z)) :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) := by
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨W, hW, hWU⟩ := motion_end_neighborhood hπ hz hK hKV hshrink hfix hpres hU
  filter_upwards [hu hW] with a ha
  exact hWU ha

/-- A homeomorphism preserving each region preserves convergence to the missing end in
both directions. Compact supports give the required control even when regions are not compact. -/
theorem tendsto_motion_end_iff (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (H : Y ≃ₜ Y) (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n)
    {A : Type*} {l : Filter A} {u : A → Y} :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) ↔ Tendsto (π ∘ u) l (𝓝 z) := by
  have hmaps : ∀ n, MapsTo H (V n) (V n) :=
    fun n y hy ↦ hpres n ▸ mem_image_of_mem H hy
  have hmapsInv : ∀ n, MapsTo H.symm (V n) (V n) := by
    intro n y hy
    obtain ⟨x, hx, hxy⟩ := (show y ∈ H '' V n from (hpres n).symm ▸ hy)
    simpa only [← hxy, H.symm_apply_apply] using hx
  constructor
  · intro hu
    have ht := tendsto_motion_end hπ hz hK hKV hshrink (symm_eqOn_compl H hfix) hmapsInv hu
    simpa only [Function.comp_def, H.symm_apply_apply] using ht
  · exact tendsto_motion_end hπ hz hK hKV hshrink hfix hmaps

end TopologyByExample.PrueferAttachment
