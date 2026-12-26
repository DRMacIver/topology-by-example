/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactMultiplierD

/-!
# D-spaces and closed maps

The closed-image and perfect-preimage theorems of Borges and Wehrly,
as stated in Gruenhage, *A survey of D-spaces*, Theorem 7.1. In the
preimage theorem it suffices that the fibres are compact and T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A closed continuous image of a D-space is a D-space. -/
theorem closed_image (h : VanDouwenDSpace X) (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Function.Surjective f) : VanDouwenDSpace Y := by
  intro N hn
  obtain ⟨D, hd, hi, hcov⟩ := h (fun x ↦ f ⁻¹' N (f x))
    (fun x ↦ ⟨(hn _).1, (hn _).2.preimage hf⟩)
  have hcl (T : Set Y) (ht : T ⊆ f '' D) : IsClosed T := by
    have he : f '' (D ∩ f ⁻¹' T) = T := by rw [image_inter_preimage, inter_eq_right.mpr ht]
    rw [← he]
    exact hc _ (isClosed_of_subset_discrete_closed inter_subset_left hi hd)
  obtain ⟨ha, hb⟩ := closedDiscrete_of_subsets hcl
  refine ⟨_, ha, hb, eq_univ_of_forall ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨z, hz, ht⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
    x ∈ ⋃ z ∈ D, f ⁻¹' N (f z))
  exact mem_iUnion₂.mpr ⟨f z, mem_image_of_mem _ hz, ht⟩

private theorem closedDiscrete_lift (hf : Continuous f) {D : Set Y}
    (hd : IsClosed D) (hi : IsDiscrete D) (ht : ∀ y, T1Space (f ⁻¹' {y}))
    (K : ∀ y, Finset (f ⁻¹' {y})) :
    IsClosed {x | f x ∈ D ∧ (⟨x, rfl⟩ : f ⁻¹' {f x}) ∈ K (f x)} ∧
    IsDiscrete {x | f x ∈ D ∧ (⟨x, rfl⟩ : f ⁻¹' {f x}) ∈ K (f x)} := by
  apply closedDiscrete_of_subsets
  intro T hs
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  by_cases he : f x ∈ D
  · obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hi (f x) he
    have hux : f x ∈ U := (show f x ∈ U ∩ D from hU.symm ▸ mem_singleton _).1
    have hsub (y) : ((↑) : (f ⁻¹' {y}) → X) ⁻¹' T ⊆ (K y : Set _) := by
      rintro ⟨z, hz⟩ hm
      change f z = y at hz
      subst y
      exact (hs hm).2
    have := ht (f x)
    have ho := ((K (f x)).finite_toSet.subset (hsub _)).isClosed.isOpen_compl
    obtain ⟨W, hw, hw'⟩ := isOpen_induced_iff.mp ho
    have hwx : x ∈ W := by
      change (⟨x, rfl⟩ : f ⁻¹' {f x}) ∈ Subtype.val ⁻¹' W
      rw [hw']
      exact hx
    refine ⟨f ⁻¹' U ∩ W, ?_, (hu.preimage hf).inter hw, hux, hwx⟩
    rintro z ⟨hz, hzw⟩ hzt
    have heq : f z ∈ U ∩ D := ⟨hz, (hs hzt).1⟩
    have hmem : (⟨z, hU ▸ heq⟩ : f ⁻¹' {f x}) ∈ Subtype.val ⁻¹' W := hzw
    rw [hw'] at hmem
    exact hmem hzt
  exact ⟨f ⁻¹' Dᶜ, fun _ hp h ↦ hp (hs h).1, hd.isOpen_compl.preimage hf, he⟩

/-- A closed continuous map with compact T₁ fibres pulls the D-space property back. -/
theorem of_perfect (h : VanDouwenDSpace Y) (hf : Continuous f) (hc : IsClosedMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) (ht : ∀ y, T1Space (f ⁻¹' {y})) : VanDouwenDSpace X := by
  classical
  intro N hn
  choose K hK using fun y ↦ (hk y).elim_finite_subcover
    (fun z : f ⁻¹' {y} ↦ N z.val) (fun _ ↦ (hn _).2)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, (hn _).1⟩)
  let U (y) := ⋃ z ∈ K y, N z.val
  let V (y) := (f '' (U y)ᶜ)ᶜ
  have hv (y) : y ∈ V y ∧ IsOpen (V y) := by
    have ho : IsOpen (U y) := isOpen_biUnion fun _ _ ↦ (hn _).2
    refine ⟨?_, (hc _ ho.isClosed_compl).isOpen_compl⟩
    rintro ⟨z, hz, he⟩
    exact hz (hK y he)
  obtain ⟨D, hd, hi, hcov⟩ := h V hv
  obtain ⟨ha, hb⟩ := closedDiscrete_lift hf hd hi ht K
  refine ⟨_, ha, hb, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hvy⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ (f x) : f x ∈ ⋃ y ∈ D, V y)
  have hu : x ∈ U y := by_contra fun hx ↦ hvy ⟨x, hx, rfl⟩
  obtain ⟨⟨z, hz⟩, hzk, hzx⟩ := mem_iUnion₂.mp hu
  change f z = y at hz
  subst y
  exact mem_iUnion₂.mpr ⟨z, ⟨hy, hzk⟩, hzx⟩

end TopologyByExample.VanDouwenDSpace
