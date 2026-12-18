/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.Perfect

/-!
# Scatteredness from countability and totally disconnected compact neighbourhoods

Split a perfect set by a relative clopen partition and keep the part avoiding
the next point in an enumeration. Compactness rules out such a descent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [TotallyDisconnectedSpace X]

private theorem shrink_perfect {s : Set X} (hs : Perfect s) (hne : s.Nonempty) (x : X) :
    ∃ t : Set X, Perfect t ∧ t.Nonempty ∧ t ⊆ s ∧ x ∉ t := by
  have h : ¬ IsPreconnected s := by
    intro h
    obtain ⟨a, ha⟩ := hne
    obtain ⟨b, ⟨_, hb⟩, hba⟩ := preperfect_iff_nhds.mp hs.preperfect a ha univ univ_mem
    exact hba (h.subsingleton hb ha)
  rw [isPreconnected_iff_subset_of_disjoint] at h
  push Not at h
  obtain ⟨u, v, hu, hv, hcov, hd, hn₁, hn₂⟩ := h
  have aux (U V : Set X) (ho : IsOpen U) (hv' : IsOpen V) (hnot : ¬ s ⊆ V)
      (hc : s ⊆ U ∪ V) (hd' : s ∩ (U ∩ V) = ∅) :
      Perfect (U ∩ s) ∧ (U ∩ s).Nonempty := by
    have he : U ∩ s = Vᶜ ∩ s := by
      ext y
      constructor
      · rintro ⟨hy, hys⟩
        exact ⟨fun hyv ↦ (Set.eq_empty_iff_forall_notMem.mp hd' y) ⟨hys, hy, hyv⟩, hys⟩
      rintro ⟨hy, hys⟩
      exact ⟨(hc hys).resolve_right hy, hys⟩
    obtain ⟨y, hy, hyv⟩ := not_subset.mp hnot
    exact ⟨⟨he.symm ▸ hv'.isClosed_compl.inter hs.isClosed, hs.preperfect.open_inter ho⟩,
      y, (hc hy).resolve_right hyv, hy⟩
  by_cases hx : x ∈ u ∩ s
  · have ht := aux v u hv hu hn₁ (union_comm u v ▸ hcov) (inter_comm u v ▸ hd)
    exact ⟨_, ht.1, ht.2, inter_subset_right, fun hy ↦
      (Set.eq_empty_iff_forall_notMem.mp hd x) ⟨hx.2, hx.1, hy.1⟩⟩
  have ht := aux u v hu hv hn₂ hcov hd
  exact ⟨_, ht.1, ht.2, inter_subset_right, hx⟩

/-- A countable totally disconnected compact space is scattered. -/
theorem countable_totallyDisconnected_compact_scattered [Countable X] [CompactSpace X] :
    ScatteredSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra h
  have hn := ne_empty_iff_nonempty.mp h
  have : Nonempty X := hn.to_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let P := {t : Set X // Perfect t ∧ t.Nonempty}
  have step (n : ℕ) (t : P) : ∃ u : P, u.val ⊆ t.val ∧ e n ∉ u.val := by
    obtain ⟨u, hu, hun, hut, hue⟩ := shrink_perfect t.property.1 t.property.2 (e n)
    exact ⟨⟨u, hu, hun⟩, hut, hue⟩
  choose F hF using step
  let C : ℕ → P := Nat.rec ⟨closure s, hs.perfect_closure, hn.mono subset_closure⟩ F
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (C n).val) (fun n ↦ (hF n (C n)).1) (fun n ↦ (C n).property.2)
    (C 0).property.1.isClosed.isCompact (fun n ↦ (C n).property.1.isClosed)
  obtain ⟨n, rfl⟩ := he y
  exact (hF n (C n)).2 (mem_iInter.mp hy (n + 1))

/-- Countable totally disconnected spaces with compact neighbourhoods are scattered. -/
theorem countable_totallyDisconnected_weaklyLocallyCompact_scattered [Countable X]
    [WeaklyLocallyCompactSpace X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : ScatteredSpace K := countable_totallyDisconnected_compact_scattered
  obtain ⟨y, hy, U, hU, hUy⟩ := ScatteredSpace.exists_isolated
    (s := (Subtype.val : K → X) ⁻¹' (interior K ∩ s))
    ⟨⟨x, mem_of_mem_nhds hxK⟩, mem_interior_iff_mem_nhds.mpr hxK, hx⟩
  obtain ⟨V, hVU, ho, hv⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  refine ⟨y, hy.2, W ∩ interior K, inter_mem (hw.mem_nhds hv)
    (isOpen_interior.mem_nhds hy.1), ?_⟩
  rintro z ⟨⟨hz, hzi⟩, hzs⟩
  exact congrArg Subtype.val (show (⟨z, interior_subset hzi⟩ : K) = y from
    hUy ⟨hVU hz, hzi, hzs⟩)

end TopologyByExample
