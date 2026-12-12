/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhOrbits

/-!
# Localizing homeomorphisms to clopen neighbourhoods

In a space with open orbits we can realize germs of homeomorphisms fixing a point by
homeomorphisms supported in a prescribed clopen neighbourhood, with finite constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Exchange just the pairs linked by a homeomorphism from one clopen set to another. -/
private theorem clopen_exchange {A B : Set X} (hA : IsClopen A) (hB : IsClopen B)
    (hab : Disjoint A B) (h : X ≃ₜ X) :
    ∃ k : X ≃ₜ X, ∀ z, (z ∈ A → h z ∈ B → k z = h z) ∧
      (z ∈ B → h.symm z ∈ A → k z = h.symm z) ∧
      (z ∉ A ∩ h ⁻¹' B → z ∉ B ∩ h.symm ⁻¹' A → k z = z) := by
  classical
  let U := A ∩ h ⁻¹' B
  let V := B ∩ h.symm ⁻¹' A
  have hu : IsClopen U := hA.inter (hB.preimage h.continuous)
  have hv : IsClopen V := hB.inter (hA.preimage h.symm.continuous)
  have disj : Disjoint U V := hab.mono inter_subset_left inter_subset_left
  let f := U.piecewise h (V.piecewise h.symm id)
  have hf : Continuous f := h.continuous.piecewise (by simp [hu.frontier_eq])
    (h.symm.continuous.piecewise (by simp [hv.frontier_eq]) continuous_id)
  have left (z : X) (hz : z ∈ U) : f z = h z := by simp [f, hz]
  have right (z : X) (hz : z ∈ V) : f z = h.symm z := by
    have hzu : z ∉ U := fun hz' ↦ Set.disjoint_left.mp disj hz' hz
    simp [f, hz, hzu]
  have rest (z : X) (hzu : z ∉ U) (hzv : z ∉ V) : f z = z := by simp [f, hzu, hzv]
  have inv (z : X) : f (f z) = z := by
    by_cases hzu : z ∈ U
    · rw [left z hzu, right (h z) ⟨hzu.2, by simpa using hzu.1⟩, h.symm_apply_apply]
    by_cases hzv : z ∈ V
    · rw [right z hzv, left (h.symm z) ⟨hzv.2, by simpa using hzv.1⟩, h.apply_symm_apply]
    · rw [rest z hzu hzv, rest z hzu hzv]
  exact ⟨⟨⟨f, f, inv, inv⟩, hf, hf⟩, fun z ↦
    ⟨fun ha hb ↦ left z ⟨ha, hb⟩, fun hb ha ↦ right z ⟨hb, ha⟩, rest z⟩⟩

/-- If there is a second clopen patch in the orbit, exchange the patches twice. -/
private theorem localize_by_exchange {A B : Set X} (hA : IsClopen A) (hB : IsClopen B)
    (hab : Disjoint A B) (h : X ≃ₜ X) {x : X} (hx : x ∈ A) (hy : h x ∈ B)
    {F : Set X} (hF : F.Finite) :
    ∃ E : Set X, E.Finite ∧ ∀ g : X ≃ₜ X, (∀ z ∈ E, g z = z) →
      ∃ k : X ≃ₜ X, (∀ z ∈ F, k z = z) ∧ (∀ z ∉ A ∪ B, k z = z) ∧
        (k : X → X) =ᶠ[𝓝 x] (g : X → X) := by
  refine ⟨insert x (F ∪ h.symm '' F), (hF.union (hF.image _)).insert _, fun g hg ↦ ?_⟩
  let t := g.trans h
  obtain ⟨u, hu⟩ := clopen_exchange hA hB hab t
  obtain ⟨v, hv⟩ := clopen_exchange hA hB hab h
  refine ⟨u.trans v.symm, ?_, ?_, ?_⟩
  · intro z hz
    change v.symm (u z) = z
    rw [v.symm_apply_eq]
    have hf : t z = h z := by simp [t, hg z (mem_insert_of_mem _ (Or.inl hz))]
    have hi : t.symm z = h.symm z := g.symm_apply_eq.mpr
      (hg _ (mem_insert_of_mem _ (Or.inr ⟨z, hz, rfl⟩))).symm
    by_cases h1 : z ∈ A ∩ h ⁻¹' B
    · rw [(hu z).1 h1.1 (hf.symm ▸ h1.2), hf, (hv z).1 h1.1 h1.2]
    by_cases h2 : z ∈ B ∩ h.symm ⁻¹' A
    · rw [(hu z).2.1 h2.1 (hi.symm ▸ h2.2), hi, (hv z).2.1 h2.1 h2.2]
    · rw [(hu z).2.2 (by simpa only [mem_inter_iff, mem_preimage, hf] using h1)
          (by simpa only [mem_inter_iff, mem_preimage, hi] using h2), (hv z).2.2 h1 h2]
  · intro z hz
    have na : z ∉ A := fun ha ↦ hz (Or.inl ha)
    have nb : z ∉ B := fun hb ↦ hz (Or.inr hb)
    change v.symm (u z) = z
    rw [v.symm_apply_eq, (hu z).2.2 (fun m ↦ na m.1) (fun m ↦ nb m.1),
      (hv z).2.2 (fun m ↦ na m.1) (fun m ↦ nb m.1)]
  · have gx := hg x (mem_insert x _)
    have tx : t x ∈ B := by simpa [t, gx] using hy
    filter_upwards [hA.isOpen.mem_nhds hx, g.continuous.continuousAt
      (hA.isOpen.mem_nhds (gx.symm ▸ hx : g x ∈ A)),
      t.continuous.continuousAt (hB.isOpen.mem_nhds tx)] with z hz hzg hzt
    exact v.symm_apply_eq.mpr (((hu z).1 hz hzt).trans ((hv (g z)).1 hzg hzt).symm)

/-- In a space with open orbits, fixing a suitable finite set suffices to realize a germ at
a point by a homeomorphism supported in a given clopen neighbourhood and fixing a prescribed
finite set pointwise. -/
theorem localize_clopen [OpenOrbitsSpace X] {C : Set X} (hC : IsClopen C) {x : X} (hx : x ∈ C)
    {F : Set X} (hF : F.Finite) :
    ∃ E : Set X, E.Finite ∧ ∀ g : X ≃ₜ X, (∀ z ∈ E, g z = z) →
      ∃ k : X ≃ₜ X, (∀ z ∈ F, k z = z) ∧ (∀ z ∉ C, k z = z) ∧
        (k : X → X) =ᶠ[𝓝 x] (g : X → X) := by
  classical
  let D := C ∩ CdhLocallyCompact.orbit x
  have hD : IsClopen D := hC.inter (CdhOrbits.isClopen_of_invariant
    fun h _ ↦ (CdhLocallyCompact.map_mem_orbit_iff h).symm)
  have hxD : x ∈ D := ⟨hx, CdhLocallyCompact.mem_orbit_self x⟩
  by_cases split : ∃ S : Set X, IsClopen S ∧ x ∈ S ∧ ¬D ⊆ S
  · obtain ⟨S, hs, hxs, hnot⟩ := split
    obtain ⟨y, ⟨hyc, h, rfl⟩, hys⟩ := Set.not_subset.mp hnot
    obtain ⟨E, he, loc⟩ := localize_by_exchange (hC.inter hs) (hC.inter hs.compl)
      (disjoint_compl_right.mono inter_subset_right inter_subset_right) h ⟨hx, hxs⟩ ⟨hyc, hys⟩ hF
    refine ⟨E, he, fun g hg ↦ ?_⟩
    obtain ⟨k, hk, hrest, hnear⟩ := loc g hg
    exact ⟨k, hk, fun z hz ↦ hrest z fun hmem ↦
      hz ((union_subset inter_subset_left inter_subset_left) hmem), hnear⟩
  · have whole {S : Set X} (hs : IsClopen S) (hxs : x ∈ S) : D ⊆ S := by
      by_contra hn
      exact split ⟨S, hs, hxs, hn⟩
    refine ⟨insert x F, hF.insert x, fun g hg ↦ ?_⟩
    have gx := hg x (mem_insert x _)
    have fw : D ⊆ g ⁻¹' D := whole (hD.preimage g.continuous) (by simpa [gx] using hxD)
    have bw : D ⊆ g.symm ⁻¹' D := whole (hD.preimage g.symm.continuous)
      (by simpa [g.symm_apply_eq.mpr gx.symm] using hxD)
    let k : X ≃ₜ X :=
      { toFun := D.piecewise g id
        invFun := D.piecewise g.symm id
        left_inv := fun z ↦ by
          by_cases hz : z ∈ D
          · simp [piecewise, hz, show g z ∈ D from fw hz]
          · simp [piecewise, hz]
        right_inv := fun z ↦ by
          by_cases hz : z ∈ D
          · simp [piecewise, hz, show g.symm z ∈ D from bw hz]
          · simp [piecewise, hz]
        continuous_toFun := g.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id
        continuous_invFun := g.symm.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id }
    refine ⟨k, ?_, ?_, ?_⟩
    · intro z hz
      change D.piecewise g id z = z
      simp [piecewise, hg z (mem_insert_of_mem x hz)]
    · intro z hz
      change D.piecewise g id z = z
      simp [show z ∉ D from fun m ↦ hz m.1]
    · filter_upwards [hD.isOpen.mem_nhds hxD] with z hz
      exact piecewise_eq_of_mem _ _ _ hz

end TopologyByExample.HomeoGroups
