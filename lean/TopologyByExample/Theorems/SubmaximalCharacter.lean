/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.CompactCharacterCoherence
public import TopologyByExample.Theorems.PointwiseCountableType
import all TopologyByExample.Theorems.SubmaximalFiltered

/-!
# Compact sets of countable character in submaximal spaces

Every open set meeting such a compact set contains an isolated
point. A sequence tending to the compact set from outside it
cannot consist only of nonisolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A compact set of countable character lies in the closure of the
isolated points. -/
theorem isolated_near_compact (h : SubmaximalSpace X)
    {K U : Set X} (hk : IsCompact K) (hb : (𝓝ˢ K).IsCountablyGenerated)
    (hu : IsOpen U) (hne : (K ∩ U).Nonempty) : ∃ x ∈ U, IsOpen ({x} : Set X) := by
  by_contra! hi
  obtain ⟨x, hx, hx'⟩ := hne
  have hf : (K ∩ U).Finite :=
    h.finite_nonisolated hk inter_subset_left fun y hy ↦ hi y hy.2
  have hc : IsClosed ((K ∩ U) \ {x}) :=
    h.closed_of_finite hf.sdiff fun y hy ↦ hi y hy.1.2
  obtain ⟨B, ho, hm⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have hp (n : ℕ) : ∃ y ∈ B n ∩ U, y ∉ K := by
    by_contra! ha
    have he : (B n ∩ U) \ ((K ∩ U) \ {x}) = {x} := by
      refine Subset.antisymm ?_ (singleton_subset_iff.mpr
        ⟨⟨(ho n).2 hx, hx'⟩, fun h ↦ h.2 rfl⟩)
      exact fun y hy ↦ by_contra fun hn ↦ hy.2 ⟨⟨ha y hy.1, hy.1.2⟩, hn⟩
    exact hi x hx' (he ▸ ((ho n).1.inter hu).sdiff hc)
  choose y hy hno using hp
  have ht : Tendsto y atTop (𝓝ˢ K) := hm.toHasBasis.tendsto_right_iff.mpr fun n _ ↦
    (eventually_ge_atTop n).mono fun m hmn ↦ hm.antitone hmn (hy m).1
  have hn : ∀ z ∈ range y, ¬ IsOpen ({z} : Set X) :=
    forall_mem_range.mpr fun n ↦ hi _ (hy n).2
  have hf' := h.finite_nonisolated (HasCountableTypeAt.compact_union_range hk ht)
    subset_union_right hn
  have hsub : K ⊆ (range y)ᶜ := by
    rintro _ hz ⟨n, rfl⟩
    exact hno n hz
  obtain ⟨n, hne⟩ := (ht.eventually
    ((h.closed_of_finite hf' hn).isOpen_compl.mem_nhdsSet.mpr hsub)).exists
  exact hne (mem_range_self n)

/-- A single nonempty compact set of countable character forces an isolated point. -/
theorem isolated_of_character (h : SubmaximalSpace X)
    (hp : HasCompactSetOfCountableCharacter X) : HasIsolatedPoint X := by
  obtain ⟨K, ⟨x, hx⟩, hk, hb⟩ := hp
  obtain ⟨y, -, hy⟩ := h.isolated_near_compact hk hb isOpen_univ ⟨x, hx, mem_univ _⟩
  exact ⟨y, hy⟩

/-- Isolated points are dense in a submaximal space of pointwise countable type. -/
theorem denseIsolated_of_pointwise (h : SubmaximalSpace X)
    (hp : PointwiseCountableType X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨K, hm, hk, hb⟩ := hp x
  exact h.isolated_near_compact hk hb hu ⟨x, hm, hx⟩

end TopologyByExample.SubmaximalSpace
