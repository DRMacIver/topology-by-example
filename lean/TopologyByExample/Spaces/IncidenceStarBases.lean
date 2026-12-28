/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceStar
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.DenseSets
import all TopologyByExample.Spaces.IncidenceStar

/-!
# The central neighbourhood and the least open sets of an incidence star

The central vertex has a compact dense neighbourhood. The least open sets
form a basis consisting of three disjoint families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IncidenceStar

open Point

private theorem centre_dense : Dense centre := by
  rintro (_ | r | r)
  · exact subset_closure (by simp [centre])
  · exact (incident r).2.mem_closed isClosed_closure (subset_closure (by simp [centre]))
  · exact subset_closure (by simp [centre])

/-- The smallest open neighbourhood of the centre is compact and dense. -/
theorem compactBounded : CompactBoundedSpace Point := by
  refine CompactBoundedSpace.of_compact_dense ?_ centre_dense
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show hub ∈ centre by simp [centre]))
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr ⟨i, by simp, centre_sub (ho i) hi h⟩⟩

/-- The member of a cover containing the centre is dense. -/
theorem quasiHClosed : QuasiHClosedSpace Point := by
  intro U ho hc
  obtain ⟨V, hv, h⟩ := mem_sUnion.mp (show hub ∈ ⋃₀ U by rw [hc]; trivial)
  exact ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton _, fun x ↦
    ⟨V, rfl, centre_dense.mono (centre_sub (ho V hv) h) x⟩⟩

/-- Every dense subset contains all edges, so is open. -/
theorem submaximal : SubmaximalSpace Point := by
  intro A hd r _
  obtain ⟨x, hx, hA⟩ := hd.inter_open_nonempty _ (open_edge r) (singleton_nonempty _)
  exact (mem_singleton_iff.mp hx) ▸ hA

private def levels : ℕ → Set (Set Point)
  | 0 => {centre}
  | 1 => range arm
  | _ + 2 => range (fun r ↦ {edge r})

private theorem levels_disjoint (n : ℕ) : (levels n).PairwiseDisjoint id := by
  match n with
  | 0 => exact (subsingleton_singleton.pairwise _)
  | 1 =>
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ h
    apply disjoint_left.mpr
    rintro x hr hs
    apply h
    exact congrArg arm (by cases x <;> simp [arm] at hr hs <;> grind)
  | _ + 2 =>
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ h
    exact disjoint_left.mpr fun _ hr hs ↦ h (congrArg singleton
      ((mem_singleton_iff.mp hr).symm.trans (mem_singleton_iff.mp hs)))

private theorem levels_basis : IsTopologicalBasis (⋃ n, levels n) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro V hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    match n with
    | 0 => obtain rfl := mem_singleton_iff.mp hn; exact centre_open
    | 1 => obtain ⟨r, rfl⟩ := hn; exact arm_open r
    | _ + 2 => obtain ⟨r, rfl⟩ := hn; exact open_edge r
  · rintro (_ | r | r) U hx ho
    · exact ⟨centre, mem_iUnion.mpr ⟨0, rfl⟩, by simp [centre], centre_sub ho hx⟩
    · exact ⟨arm r, mem_iUnion.mpr ⟨1, mem_range_self r⟩, by simp [arm],
        insert_subset hx (singleton_subset_iff.mpr (ho r (.inr hx)))⟩
    · exact ⟨{edge r}, mem_iUnion.mpr ⟨2, mem_range_self r⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- The central vertex, leaves and edges give three disjoint families. -/
theorem sigmaDisjointBase : HasSigmaDisjointBase Point :=
  ⟨levels, levels_disjoint, levels_basis⟩

/-- Each point belongs to at most one basis member in each of the three families. -/
theorem pointFiniteBase : HasPointFiniteBase Point := by
  refine ⟨_, levels_basis, fun x ↦ ?_⟩
  have hf (n : ℕ) : {U ∈ levels n | x ∈ U}.Finite := by
    apply Set.Subsingleton.finite
    rintro U ⟨hu, hx⟩ V ⟨hv, hy⟩
    by_contra h
    exact disjoint_left.mp (levels_disjoint n hu hv h) hx hy
  refine ((hf 0).union ((hf 1).union (hf 2))).subset ?_
  rintro V ⟨hv, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  match n with
  | 0 => exact .inl ⟨hn, hx⟩
  | 1 => exact .inr (.inl ⟨hn, hx⟩)
  | _ + 2 => exact .inr (.inr ⟨hn, hx⟩)

end TopologyByExample.IncidenceStar
