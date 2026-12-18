/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FiniteLeafExtension

/-!
# Compact sets in private extensions over KC spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [KCSpace X]

namespace PrivateExtension

/-- Over a KC base the private extension has compact intersections of compact sets. -/
theorem compact_inter_of_kc {K L : Set (PrivateExtension X)}
    (hk : IsCompact K) (hl : IsCompact L) : IsCompact (K ∩ L) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  obtain ⟨z, hz, ht⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  have hm := le_principal_iff.mp hf
  by_cases hp : ∃ x i, {leaf x i} ∈ f
  · obtain ⟨x, i, hi⟩ := hp
    obtain ⟨a, rfl, ha⟩ := Filter.nonempty_of_mem (inter_mem hi hm)
    exact ⟨_, ha, le_nhds_iff.mpr fun _ hx _ ↦ mem_of_superset hi (singleton_subset_iff.mpr hx)⟩
  cases z with
  | leaf x i => exact (hp ⟨x, i, ht ((open_leaf x i).mem_nhds rfl)⟩).elim
  | base x =>
    refine ⟨_, ⟨hz, ?_⟩, ht⟩
    let D : Set (PrivateExtension X) := {leaf x true} ∪ {leaf x false}
    have hd : IsOpen D := (open_leaf x true).union (open_leaf x false)
    have hn : Dᶜ ∈ f := by
      unfold D
      rw [compl_union]
      exact inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ⟨x, true, h⟩)
        (Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ⟨x, false, h⟩)
    have hc := KCSpace.isClosed_of_isCompact _ ((hl.inter_right hd.isClosed_compl).image
      continuous_proj)
    have hx : x ∈ proj '' (L ∩ Dᶜ) :=
      hc.mem_of_tendsto ((continuous_proj.tendsto (base x)).mono_left ht)
        (eventually_of_mem (inter_mem hm hn) fun a ha ↦ ⟨a, ⟨ha.1.2, ha.2⟩, rfl⟩)
    obtain ⟨a, ⟨ha, hd'⟩, he⟩ := hx
    cases a with
    | base y => exact (show y = x from he) ▸ ha
    | leaf y i =>
      have : y = x := he
      subst y
      cases i <;> simp [D] at hd'

/-- The private extension of a KC space is coherent. -/
theorem coherent_of_kc : CoherentSpace (PrivateExtension X) :=
  ⟨fun _ _ h _ k _ ↦ compact_inter_of_kc h k⟩

end PrivateExtension

namespace FiniteLeafExtension

/-- Adjoining private sequences preserves the KC property. -/
theorem kc : KCSpace (FiniteLeafExtension X) := by
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp ?_⟩
  intro x hx
  have h := hk.inter_right ((KCSpace.isClosed_of_isCompact {x} isCompact_singleton).preimage
    continuous_proj)
  obtain ⟨t, ht⟩ := h.elim_finite_subcover (fun p : X × ℕ ↦ {leaf p})
    (fun p ↦ (clopen_leaf p).isOpen) (by
      rintro (y | p) ⟨hy, he⟩
      · exact (hx ((show y = x from he) ▸ hy)).elim
      exact mem_iUnion.mpr ⟨p, rfl⟩)
  let A := leaf '' (t : Set (X × ℕ))
  have ho : IsOpen A := by
    rintro y ⟨p, _, he⟩
    cases he
  have hc := KCSpace.isClosed_of_isCompact _ ((hk.inter_right ho.isClosed_compl).image
    continuous_proj)
  refine ⟨_, t, hc.isOpen_compl, ?_, t.finite_toSet, ?_⟩
  · rintro ⟨z, ⟨hz, hn⟩, he⟩
    obtain ⟨p, hp, rfl⟩ := mem_iUnion₂.mp (ht ⟨hz, he⟩)
    exact hn ⟨p, hp, rfl⟩
  exact fun z hz hk' ↦ hz.1 ⟨z, ⟨hk', hz.2⟩, rfl⟩

end FiniteLeafExtension

end TopologyByExample
