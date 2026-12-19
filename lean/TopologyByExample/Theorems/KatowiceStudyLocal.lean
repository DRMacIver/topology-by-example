/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KatowiceStudyClopens
public import TopologyByExample.Theorems.KatowiceStudyMinimum
public import Mathlib.Topology.IsLocalHomeomorph

/-!
# Recovering the least size of a member from local topology

A free ultrafilter has a basis of clopens homeomorphic to the remainder
of an infinite discrete space precisely when that space has the minimum
cardinality of a member. Consequently this cardinal is preserved under
local homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology Cardinal PaperOmegaStar

namespace TopologyByExample.DiscreteRemainder

universe u

variable {X Y : Type u}

/-- Every neighbourhood contains a basic neighbourhood whose representative
is as small as possible. -/
public theorem exists_minimal_patch {p : FreeUltrafilters X} {U : Set (FreeUltrafilters X)}
    (hu : U ∈ 𝓝 p) : ∃ A ∈ p.val, #A = minMember p ∧ patch A ⊆ U := by
  obtain ⟨A, ha, he⟩ := exists_minMember p
  obtain ⟨B, hb, hs⟩ := exists_patch_subset hu
  have h : A ∩ B ∈ p.val := inter_mem ha hb
  refine ⟨A ∩ B, h, le_antisymm ?_ (minMember_le h), fun q hq ↦ hs ?_⟩
  · exact (mk_le_mk_of_subset inter_subset_left).trans_eq he
  · exact mem_of_superset (show A ∩ B ∈ q.val from hq) inter_subset_right

/-- The clopen neighbourhood bases of a fixed discrete remainder type
detect the least cardinality of a member of an ultrafilter. -/
public theorem clopen_basis_iff (p : FreeUltrafilters X) (Y : Type u) [Infinite Y] :
    (∀ U ∈ 𝓝 p, ∃ C : Set (FreeUltrafilters X), IsClopen C ∧ p ∈ C ∧ C ⊆ U ∧
      Nonempty (C ≃ₜ FreeUltrafilters Y)) ↔ minMember p = #Y := by
  constructor
  · intro h
    obtain ⟨A, ha, he⟩ := exists_minMember p
    obtain ⟨C, hc, hp, hs, ⟨e⟩⟩ := h _ ((isClopen_patch A).isOpen.mem_nhds ha)
    obtain ⟨B, rfl⟩ := exists_patch hc
    have hm : A ∩ B ∈ p.val := inter_mem ha hp
    have ht : patch (A ∩ B) = patch B := by
      ext q
      exact ⟨fun h' ↦ mem_of_superset h' inter_subset_right, fun h' ↦ inter_mem (hs h') h'⟩
    have : Infinite (A ∩ B : Set X) := infinite_coe_iff.mpr (infinite_of_mem hm)
    have heq : #(A ∩ B : Set X) = #Y := by
      simpa only [lift_id] using (homeomorphic_iff (X := ↥(A ∩ B : Set X)) (Y := Y)).mp
        ⟨(patchHomeomorph _).trans ((Homeomorph.setCongr ht).trans e)⟩
    exact (le_antisymm (minMember_le hm)
      ((mk_le_mk_of_subset inter_subset_left).trans_eq he)).trans heq
  · intro h U hu
    obtain ⟨A, ha, he, hs⟩ := exists_minimal_patch hu
    have : Infinite A := infinite_coe_iff.mpr (infinite_of_mem ha)
    obtain ⟨e⟩ := (homeomorphic_iff (X := A) (Y := Y)).mpr
      (by simpa only [lift_id] using he.trans h)
    exact ⟨_, isClopen_patch A, ha, hs, ⟨(patchHomeomorph A).symm.trans e⟩⟩

/-- Homeomorphisms of open pieces preserve the minimum size of a member
at every point of the source. -/
public theorem minMember_openPartialHomeomorph
    (e : OpenPartialHomeomorph (FreeUltrafilters X) (FreeUltrafilters Y))
    {p : FreeUltrafilters X} (hp : p ∈ e.source) : minMember (e p) = minMember p := by
  obtain ⟨A, ha, hA⟩ := exists_minMember p
  have : Infinite A := infinite_coe_iff.mpr (infinite_of_mem ha)
  refine Eq.trans ((clopen_basis_iff (e p) A).mp ?_) hA
  intro U hu
  obtain ⟨C, hc, hpC, hs, ⟨g⟩⟩ := (clopen_basis_iff p A).mpr hA.symm _
    (inter_mem (e.open_source.mem_nhds hp) ((e.continuousAt hp).preimage_mem_nhds hu))
  have hsub : C ⊆ e.source := hs.trans inter_subset_left
  have hi : IsClopen (e '' C) :=
    ⟨(hc.isClosed.isCompact.image_of_continuousOn (e.continuousOn.mono hsub)).isClosed,
      e.isOpen_image_of_subset_source hc.isOpen hsub⟩
  exact ⟨_, hi, mem_image_of_mem _ hpC, image_subset_iff.mpr (hs.trans inter_subset_right),
    ⟨(e.homeomorphOfImageSubsetSource hsub rfl).symm.trans g⟩⟩

/-- Local homeomorphisms of discrete remainders preserve the least
cardinality of a member. -/
public theorem minMember_localHomeomorph
    {f : FreeUltrafilters X → FreeUltrafilters Y} (hf : IsLocalHomeomorph f)
    (p : FreeUltrafilters X) : minMember (f p) = minMember p := by
  obtain ⟨e, he, rfl⟩ := hf p
  exact minMember_openPartialHomeomorph e he

end TopologyByExample.DiscreteRemainder
