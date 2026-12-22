/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharedExtension
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods in the shared extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SharedExtension

variable {X : Type*} [TopologicalSpace X]

private theorem expand_subset {S : Set X} {U : Set (SharedExtension X)}
    (hs : S.Nonempty) (ho : IsOpen U) (h : S ⊆ base ⁻¹' U) : expand S ⊆ U := by
  obtain ⟨x, hx⟩ := hs
  rintro (y | y | n) hy
  · exact h hy
  · exact (ho.2 y (h hy)).1
  exact (ho.2 x (h hx)).2 n

/-- Expansion of a nonempty compact set is compact. -/
theorem compact_expand {S : Set X} (hs : S.Nonempty) (hc : IsCompact S) :
    IsCompact (expand S) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover (fun i ↦ base ⁻¹' U i) (fun i ↦ (ho i).1)
    (fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show base x ∈ expand S from hx))
      exact mem_iUnion.mpr ⟨i, hi⟩)
  refine ⟨F, expand_subset hs (isOpen_biUnion fun i _ ↦ ho i) fun x hx ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hf hx)
  exact mem_iUnion₂.mpr ⟨i, hi, h⟩

/-- A nonempty compact space has compact shared extension. -/
theorem compact [Nonempty X] [CompactSpace X] : CompactSpace (SharedExtension X) := by
  have he : expand (univ : Set X) = univ :=
    eq_univ_of_forall fun z ↦ by cases z <;> trivial
  exact isCompact_univ_iff.mp (he ▸ compact_expand univ_nonempty isCompact_univ)

private theorem nhds_expand {x : X} {S : Set X} (h : S ∈ 𝓝 x) :
    expand S ∈ 𝓝 (base x) := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
  refine mem_nhds_iff.mpr ⟨expand U, ?_, open_expand ho, hx⟩
  rintro (y | y | n) hy
  · exact hu hy
  · exact hu hy
  trivial

/-- Local compactness passes to the extension. -/
theorem locallyCompact [LocallyCompactSpace X] : LocallyCompactSpace (SharedExtension X) := by
  constructor
  rintro (x | x | n) U hu
  · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨S, hs, hsub, hc⟩ := LocallyCompactSpace.local_compact_nhds x _
      (ho.1.mem_nhds (show x ∈ base ⁻¹' V from hx))
    have hn := Filter.nonempty_of_mem hs
    exact ⟨_, nhds_expand hs, (expand_subset hn ho hsub).trans hv, compact_expand hn hc⟩
  · exact ⟨_, (open_leaf x).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
      isCompact_singleton⟩
  exact ⟨_, (open_hub n).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
    isCompact_singleton⟩

/-- Weak local compactness is reflected by the closed embedding. -/
theorem weak_of_extension [WeaklyLocallyCompactSpace (SharedExtension X)] :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (base x)
  exact ⟨_, embedding.isCompact_preimage hk, embedding.continuous.continuousAt.preimage_mem_nhds hx⟩

/-- Compactness is reflected by the closed embedding. -/
theorem compact_of_extension [CompactSpace (SharedExtension X)] : CompactSpace X :=
  isCompact_univ_iff.mp (embedding.isCompact_preimage isCompact_univ)

end TopologyByExample.SharedExtension
