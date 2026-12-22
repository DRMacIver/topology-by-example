/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.CozeroMore

/-!
# Cozero complementation above the long ray

Every continuous real function is constant on each fibre of the projection.
A dense union of two cozero sets on the closed long ray must contain its
endpoint, since even a countable intersection of its neighbourhoods contains
a tail. The pullback of the union therefore covers the open interval as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter OnePoint

namespace TopologyByExample.IntervalTip

open Space

private theorem nhds_of_gdelta {S : Set (OnePoint LongRay)} (hs : IsGδ S) (he : ∞ ∈ S) :
    S ∈ 𝓝 ∞ := by
  obtain ⟨T, ho, hc, rfl⟩ := hs
  have hU (U : T) : ∃ b : LongRay, ∀ x : LongRay, b < x → (x : OnePoint LongRay) ∈ U.val := by
    obtain ⟨K, ⟨_, hk⟩, hku⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
      ((ho _ U.property).mem_nhds (he _ U.property))
    obtain ⟨b, hb⟩ := hk.bddAbove
    exact ⟨b, fun x hx ↦ hku (.inl ⟨x, fun h ↦ hx.not_ge (hb h), rfl⟩)⟩
  choose b hb using hU
  have := hc.to_subtype
  obtain ⟨a, ha⟩ := LongRay.bddAbove_of_countable (countable_range b)
  have hk : IsCompact (Iic a) := Icc_bot (a := a) ▸ isCompact_Icc
  refine OnePoint.hasBasis_nhds_infty.mem_iff.mpr ⟨Iic a, ⟨isClosed_Iic, hk⟩, ?_⟩
  rintro _ (⟨x, hx, rfl⟩ | rfl)
  · exact fun U hu ↦ hb ⟨U, hu⟩ x ((ha (mem_range_self _)).trans_lt (lt_of_not_ge hx))
  · exact he

private theorem gdelta {X : Type} [TopologicalSpace X] {U : Set X} (h : IsCozero U) :
    IsGδ Uᶜ := by
  obtain ⟨f, hf, he⟩ := h
  rw [← he]
  exact isClosed_singleton.isGδ.preimage hf

/-- Cozero complementation lifts from the closed long ray along the projection. -/
theorem cozero : CozeroComplementedSpace Space := by
  constructor
  intro U hu
  have hb := hu.preimage continuous_base
  have hU : U = proj ⁻¹' (base ⁻¹' U) := by
    obtain ⟨f, hf, he⟩ := hu
    apply compl_injective
    rw [← preimage_compl, ← preimage_compl, ← he]
    ext x
    change f x = 0 ↔ f (base (proj x)) = 0
    rw [((specializes_proj x).map hf).eq]
  obtain ⟨V, hv, hdis, hd⟩ := CozeroMore.closedRay.out _ hb
  refine ⟨proj ⁻¹' V, hv.preimage continuous_proj, ?_, ?_⟩
  · rw [hU]
    exact hdis.preimage proj
  · have he : ∞ ∈ (base ⁻¹' U) ∪ V := by
      by_contra h
      have hg : IsGδ ((base ⁻¹' U) ∪ V)ᶜ := by
        rw [compl_union]
        exact (gdelta hb).inter (gdelta hv)
      obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp (hd ∞) _ (nhds_of_gdelta hg h)
      exact hx hx'
    rw [hU, ← preimage_union]
    rintro (x | t)
    · exact closure_mono
        (show base '' (base ⁻¹' U ∪ V) ⊆ proj ⁻¹' (base ⁻¹' U ∪ V) from by
          rintro _ ⟨_, hy, rfl⟩
          exact hy)
        (image_closure_subset_closure_image continuous_base ⟨x, hd x, rfl⟩)
    · exact subset_closure he

end TopologyByExample.IntervalTip
