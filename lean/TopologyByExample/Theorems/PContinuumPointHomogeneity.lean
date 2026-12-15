/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PPointHomogeneity
public import TopologyByExample.Theorems.StoneCechRemainderInterface

/-!
# `P_κ`-points and Rudin's homogeneity theorem under CH

A point `p` is a `P_κ`-point when every intersection of fewer than `κ` open neighbourhoods of `p`
is again a neighbourhood of `p`. For `κ > ℵ₀` such a point is a P-point
(`SpecialPoints.isPPoint_of_interior_sInter`). Under CH, `𝔠 = ℵ₁`, so the `P_𝔠`-points of
`ℕ* = βℕ \ ℕ` are exactly its P-points, and W. Rudin's theorem that any two P-points of `ℕ*` are
related by an autohomeomorphism (`StoneCechRemainder.exists_homeomorph_pPoints`) applies to them
(`StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.SpecialPoints

variable {X : Type} [TopologicalSpace X]

/-- A point at which every intersection of fewer than `κ` open neighbourhoods is a neighbourhood,
for some `κ > ℵ₀`, is a P-point. -/
theorem isPPoint_of_interior_sInter {p : X} {κ : Cardinal.{0}} (hκ : ℵ₀ < κ)
    (h : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰)) :
    IsPPoint p := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have hU : ∀ s ∈ S, ∃ U ⊆ s, IsOpen U ∧ p ∈ U := fun s hs ↦ mem_nhds_iff.1 (hSn s hs)
  choose! U hUs hUo hpU using hU
  have hcount : (U '' S).Countable := hS.image U
  have hlt : #(U '' S) < κ := lt_of_le_of_lt (le_aleph0_iff_set_countable.2 hcount) hκ
  have hp := h (U '' S) hlt (by
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨hUo s hs, hpU s hs⟩)
  refine mem_of_superset (mem_interior_iff_mem_nhds.1 hp) ?_
  intro x hx
  simp only [mem_sInter, forall_mem_image] at hx
  exact mem_sInter.2 fun s hs ↦ hUs s hs (hx hs)

/-- P-points are preserved by homeomorphisms. -/
theorem IsPPoint.map_homeomorph {Y : Type} [TopologicalSpace Y] (e : X ≃ₜ Y) {p : X}
    (hp : IsPPoint p) : IsPPoint (e p) := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have hpre : ∀ s ∈ S, e ⁻¹' s ∈ 𝓝 p := fun s hs ↦ by
    rw [← e.map_nhds_eq] at hSn
    exact hSn s hs
  have hinter : ⋂₀ ((e ⁻¹' ·) '' S) ∈ 𝓝 p :=
    @CountableInterFilter.countable_sInter_mem _ _ hp _ (hS.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact hpre s hs)
  rw [← e.map_nhds_eq]
  refine Filter.mem_map.2 (mem_of_superset hinter ?_)
  intro x hx
  simp only [mem_sInter, forall_mem_image, mem_preimage] at hx
  exact mem_sInter.2 fun s hs ↦ hx hs

end TopologyByExample.SpecialPoints

namespace TopologyByExample.StoneCechRemainder

/-- **Rudin's theorem for `P_𝔠`-points under CH.** Assuming `𝔠 = ℵ₁`, any two `P_𝔠`-points of the
remainder `ℕ*` are related by an autohomeomorphism of `ℕ*`. -/
theorem exists_homeomorph_of_pContinuumPoint_of_ch (hCH : continuum.{0} = aleph 1) {p q : Carrier}
    (hp : ∀ 𝒰 : Set (Set Carrier), #𝒰 < 𝔠 → (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰))
    (hq : ∀ 𝒰 : Set (Set Carrier), #𝒰 < 𝔠 → (∀ U ∈ 𝒰, IsOpen U ∧ q ∈ U) → q ∈ interior (⋂₀ 𝒰)) :
    ∃ h : Carrier ≃ₜ Carrier, h p = q := by
  have hκ : ℵ₀ < 𝔠 := aleph0_lt_continuum
  let e := cofiniteHomeomorph.symm
  have hp' := (SpecialPoints.isPPoint_of_interior_sInter hκ hp).map_homeomorph e
  have hq' := (SpecialPoints.isPPoint_of_interior_sInter hκ hq).map_homeomorph e
  obtain ⟨g, hg⟩ := exists_homeomorph_pPoints hCH hp' hq'
  refine ⟨(e.trans g).trans e.symm, ?_⟩
  simp [hg]

end TopologyByExample.StoneCechRemainder
