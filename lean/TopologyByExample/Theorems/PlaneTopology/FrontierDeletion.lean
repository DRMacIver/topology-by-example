/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
public import TopologyByExample.Theorems.PlaneTopology.FrontierSeparator
public import TauCetiPlane.Topology.JordanCurve.Separation
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Detecting cut points using a Jordan boundary

For a closed map parametrising a planar domain from a domain with Jordan
boundary, a boundary value has a single preimage exactly when it is not a
cut point of the omitted set. The map must be a bijection in the interior
and must take the source frontier onto the target frontier. For the value
in question, we require that its preimage have empty relative interior on
the source frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TauCeti

namespace TopologyByExample

/-- Deletion preserves preconnectedness of a closed set if it preserves
preconnectedness of both its frontier and the ambient space. -/
theorem isPreconnected_sdiff_of_isPreconnected_frontier_sdiff
    {X : Type*} [TopologicalSpace X] {K D : Set X}
    (hk : IsClosed K) (hsub : D ⊆ K) (hc : IsPreconnected Dᶜ)
    (hf : IsPreconnected (frontier K \ D)) :
    IsPreconnected (K \ D) := by
  by_cases hu : K = univ
  · rwa [hu, ← compl_eq_univ_sdiff]
  obtain ⟨x, hx⟩ := (Set.ne_univ_iff_exists_notMem K).mp hu
  have h := isPreconnected_sdiff_union_of_frontier_subset (D := Kᶜ) hc hf
    (by rw [frontier_compl]; exact fun _ h ↦ ⟨h.2, h.1⟩)
    ⟨x, fun h ↦ hx (hsub h), Or.inl hx⟩
  have heq : Dᶜ \ Kᶜ = K \ D :=
    Set.ext fun _ ↦ ⟨fun h ↦ ⟨not_not.mp h.2, h.1⟩, fun h ↦ ⟨h.2, not_not.mpr h.1⟩⟩
  rwa [heq, union_eq_self_of_subset_right (sdiff_subset_sdiff_left hk.frontier_subset)] at h

/-- For a closed parametrisation from a domain with Jordan boundary, a
frontier value whose fibre has empty relative interior is attained uniquely
precisely when deleting it leaves the omitted set preconnected. -/
theorem isPreconnected_sdiff_singleton_iff_existsUnique_of_jordan_frontier
    {X : Type*} [MetricSpace X] [ProperSpace X] {D : Set X}
    {F : X → ℂ} {K : Set ℂ} {p : ℂ}
    (hd : IsPreconnected D) (hj : IsJordanCurve (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : F '' frontier D = frontier K)
    (hp : p ∈ frontier K)
    (hden : frontier D ⊆ closure (frontier D \ F ⁻¹' {p})) :
    IsPreconnected (K \ {p}) ↔ ∃! z, z ∈ frontier D ∧ F z = p := by
  have hpK := hk.frontier_subset hp
  constructor
  · intro h
    have hpre := isPreconnected_frontier_sdiff_preimage_of_isPreconnected_sdiff hd
      hj.isCompact.isBounded hf hproper hk hbij
      (fun _ hz ↦ hk.frontier_subset (hm ▸ mem_image_of_mem F hz)) hpK h
    obtain ⟨z, hz, hzp⟩ := (show p ∈ F '' frontier D from hm.symm ▸ hp)
    refine ⟨z, ⟨hz, hzp⟩, fun w hw ↦ ?_⟩
    by_contra hne
    apply hj.not_isPreconnected_sdiff_pair hw.1 hz hne
    refine hpre.subset_closure ?_ (sdiff_subset.trans hden)
    apply sdiff_subset_sdiff_right
    rintro u (rfl | hu)
    · exact hw.2
    · exact (show u = z from hu).symm ▸ hzp
  · rintro ⟨z, ⟨-, hzp⟩, huniq⟩
    apply isPreconnected_sdiff_of_isPreconnected_frontier_sdiff hk
      (singleton_subset_iff.mpr hpK) (isConnected_compl_singleton_of_one_lt_rank
        (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) p).isPreconnected
    have he : F '' (frontier D \ {z}) = frontier K \ {p} := by
      ext w
      constructor
      · rintro ⟨a, ⟨ha, haz⟩, rfl⟩
        exact ⟨hm ▸ mem_image_of_mem F ha, fun he ↦ haz (huniq a ⟨ha, he⟩)⟩
      · rintro ⟨hw, hwp⟩
        obtain ⟨a, ha, rfl⟩ := (show w ∈ F '' frontier D from hm.symm ▸ hw)
        exact ⟨a, ⟨ha, fun h ↦ hwp ((congrArg F (show a = z from h)).trans hzp)⟩, rfl⟩
    rw [← he]
    exact (hj.isPathConnected_sdiff_singleton z).isConnected.isPreconnected.image F
      (hf.mono (sdiff_subset.trans frontier_subset_closure))

end TopologyByExample
